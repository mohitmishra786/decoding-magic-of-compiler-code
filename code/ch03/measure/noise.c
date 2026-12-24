/* 2000 runs of the same loop: the first ones in order, then the spread. With
 * -DEMPTY nothing writes to the array, and the compiler finds that out. */
#include "../../common/bench.h"

enum { RUNS = 2000, N = 20000 };
// ANCHOR: run
static int values[N];
static volatile int sink;

static double run(void)
{
    double start = bench_seconds();
    int sum = 0;
    for (int i = 0; i < N; i++)
        sum ^= values[i] * i;
    sink = sum;
    return (bench_seconds() - start) * 1e6;
}
// ANCHOR_END: run

int main(void)
{
    static double us[RUNS], empty[RUNS];
#ifndef EMPTY
    for (int i = 0; i < N; i++)
        values[i] = i * 7;
#endif
    for (int i = 0; i < RUNS; i++)
        us[i] = run();
    printf("first runs, us:");
    for (int i = 0; i < 8; i++)
        printf(" %.2f", us[i]);
    double sum = 0;
    for (int i = 0; i < RUNS; i++)
        sum += us[i];
    qsort(us, RUNS, sizeof *us, bench_order);
    printf("\nmean %.2f, median %.2f\n", sum / RUNS, us[RUNS / 2]);
    static const double at[] = {0, 0.01, 0.1, 0.25, 0.5, 0.75, 0.9, 0.99, 0.999, 1};
    for (int i = 0; i < 10; i++)
        printf("%5.1f%% of runs within %8.2f us\n", at[i] * 100, us[(int)(at[i] * (RUNS - 1))]);
    /* 24 classes, 1% of the minimum wide */
    int count[24] = {0};
    for (int i = 0; i < RUNS; i++) {
        int class = (int)((us[i] / us[0] - 1) * 100);
        count[class < 23 ? class : 23]++;
    }
    printf("classes of 1%% above the minimum:");
    for (int i = 0; i < 24; i++)
        printf(" %d", count[i]);
    for (int i = 0; i < RUNS; i++) {
        double start = bench_seconds();
        empty[i] = (bench_seconds() - start) * 1e9;
    }
    qsort(empty, RUNS, sizeof *empty, bench_order);
    printf("\nan empty measurement: median %.0f ns\n", empty[RUNS / 2]);
}
