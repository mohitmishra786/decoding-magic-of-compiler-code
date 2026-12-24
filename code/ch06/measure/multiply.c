#include "../../common/bench.h"

enum { N = 512, ELEMENTS = 1 << 26, PICKS = 1 << 20 };
typedef void multiply(float c[restrict N][N], const float a[N][N], const float b[N][N]);
multiply multiply_dot, multiply_rows, multiply_tiled, multiply_update;
unsigned sum_picked(const unsigned *, const unsigned *, int);
unsigned sum_prefetched(const unsigned *, const unsigned *, int);

static float a[N][N], b[N][N], c[N][N];
static unsigned *data, *pick;
static volatile unsigned sink;

static void run(void *f) { (*(multiply **)f)(c, a, b); }
static void plain(void *unused) { (void)unused; sink = sum_picked(data, pick, PICKS); }
static void ahead(void *unused) { (void)unused; sink = sum_prefetched(data, pick, PICKS); }

int main(void)
{
    static multiply *dot = multiply_dot, *rows = multiply_rows, *tiled = multiply_tiled, *update = multiply_update;
    for (int i = 0; i < N * N; i++)
        a[i / N][i % N] = (float)(i % 7), b[i / N][i % N] = (float)(i % 5);
    double count = (double)N * N * N;
    bench_header();
    bench("dot", run, &dot, count);
    bench("rows", run, &rows, count);
    bench("tiled", run, &tiled, count);
    bench("update", run, &update, count);
    data = calloc(ELEMENTS, sizeof *data);
    pick = calloc(PICKS, sizeof *pick);
    for (unsigned i = 0; i < ELEMENTS; i++)
        data[i] = i;
    for (unsigned i = 0; i < PICKS; i++)
        pick[i] = i;
    bench("in order", plain, 0, PICKS);
    bench("in order, prefetched", ahead, 0, PICKS);
    uint64_t state = 88172645463325252u;
    for (unsigned i = 0; i < PICKS; i++) {
        state ^= state << 13, state ^= state >> 7, state ^= state << 17;
        pick[i] = (unsigned)(state % ELEMENTS);
    }
    bench("random", plain, 0, PICKS);
    bench("random, prefetched", ahead, 0, PICKS);
}
