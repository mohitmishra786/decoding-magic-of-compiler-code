/* Sum of a square matrix by rows and by columns, for sizes around a power of
 * two. Whole matrix in one run, time for each element. */
#include "../../common/bench.h"

static unsigned *a;
static int n;
static volatile unsigned sink;

// ANCHOR: loops
static void rows(void *unused)
{
    (void)unused;
    unsigned sum = 0;
    for (int i = 0; i < n; i++)
        for (int j = 0; j < n; j++)
            sum += a[i * n + j];
    sink = sum;
}

static void columns(void *unused)
{
    (void)unused;
    unsigned sum = 0;
    for (int j = 0; j < n; j++)
        for (int i = 0; i < n; i++)
            sum += a[i * n + j];
    sink = sum;
}
// ANCHOR_END: loops

int main(void)
{
    static const int sizes[] = {64, 500, 512, 1000, 1024, 4000, 4096};
    a = aligned_alloc(4096, sizeof *a * 4096 * 4096);
    for (int i = 0; i < 4096 * 4096; i++)
        a[i] = (unsigned)i;
    bench_header();
    for (int k = 0; k < 7; k++) {
        char name[40];
        n = sizes[k];
        snprintf(name, sizeof name, "rows, n = %d", n);
        bench(name, rows, 0, (double)n * n);
        snprintf(name, sizeof name, "columns, n = %d", n);
        bench(name, columns, 0, (double)n * n);
    }
}
