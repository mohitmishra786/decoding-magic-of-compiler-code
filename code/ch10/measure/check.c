/* What the overlap check costs for short and long arrays, and what happens when
 * it fails. */
#include "../../common/bench.h"

typedef void work(float *, const float *, float, int);
work saxpy, saxpy_restrict;
static float *data;
static int n, repeat, distance;

static void run(work *f)
{
    for (int r = 0; r < repeat; r++)
        f(data + distance, data, 0.0f, n);
}
static void checked(void *u) { (void)u; run(saxpy); }
static void promised(void *u) { (void)u; run(saxpy_restrict); }

int main(void)
{
    static const int sizes[] = {4, 16, 64, 1000};
    data = aligned_alloc(64, 65536);
    memset(data, 0, 65536);
    bench_header();
    for (int k = 0; k < 4; k++) {
        char name[40];
        n = sizes[k], repeat = 200000 / n, distance = 4096;
        double count = (double)n * repeat;
        snprintf(name, sizeof name, "check, n = %d", n);
        bench(name, checked, 0, count);
        snprintf(name, sizeof name, "restrict, n = %d", n);
        bench(name, promised, 0, count);
        distance = 1;
        snprintf(name, sizeof name, "check fails, n = %d", n);
        bench(name, checked, 0, count);
    }
}
