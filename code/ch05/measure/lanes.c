/* The loops of the chapter, once as the compiler makes them at -O3 and once
 * with vectorisation switched off. Build with -DNAME=... to label the lines. */
#include "../../common/bench.h"

void add_arrays(float *, const float *, const float *, int);
int sum_int(const int *, int);
float sum_float(const float *, int), sum_reordered(const float *, int);

static float *a, *b, *c;
static int *ints, n;
static volatile float fsink;
static volatile int isink;
static int repeat;

static void add(void *unused)
{
    (void)unused;
    for (int r = 0; r < repeat; r++)
        add_arrays(c, a, b, n);
}
static void ints_(void *unused)
{
    (void)unused;
    for (int r = 0; r < repeat; r++)
        isink = sum_int(ints, n);
}
static void floats(void *unused)
{
    (void)unused;
    for (int r = 0; r < repeat; r++)
        fsink = sum_float(a, n);
}
static void reordered(void *unused)
{
    (void)unused;
    for (int r = 0; r < repeat; r++)
        fsink = sum_reordered(a, n);
}

int main(void)
{
    static const int sizes[] = {7, 2000, 20000000};
    size_t bytes = sizeof(float) * 20000000;
    a = aligned_alloc(64, bytes), b = aligned_alloc(64, bytes);
    c = aligned_alloc(64, bytes), ints = aligned_alloc(64, bytes);
    for (int i = 0; i < 20000000; i++)
        a[i] = (float)(i % 10), b[i] = 1, c[i] = 0, ints[i] = i % 10;
    bench_header();
    for (int k = 0; k < 3; k++) {
        n = sizes[k];
        repeat = n < 100 ? 20000 : n < 100000 ? 200 : 1;
        double count = (double)n * repeat;
        char name[40];
#define ROW(text, f) snprintf(name, sizeof name, text ", %d", n), bench(name, f, 0, count)
        ROW("add", add);
        ROW("sum int", ints_);
        ROW("sum float", floats);
        ROW("sum reordered", reordered);
    }
}
