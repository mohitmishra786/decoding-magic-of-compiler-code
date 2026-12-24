/* A division by 13 against a division by a variable that holds 13. */
#include "../../common/bench.h"

unsigned sum_div13(const int *, int), sum_div_any(const int *, int, int);
int chain_div13(int, int), chain_div_any(int, int, int);

enum { N = 4096, ROUNDS = 500 };
static int values[N];
static volatile unsigned sink;
static volatile int divisor = 13;

static void independent_const(void *arg)
{
    (void)arg;
    for (int r = 0; r < ROUNDS; r++)
        sink = sum_div13(values, N);
}
static void independent_any(void *arg)
{
    (void)arg;
    for (int r = 0; r < ROUNDS; r++)
        sink = sum_div_any(values, N, divisor);
}
static void chain_const(void *arg)
{
    (void)arg;
    sink = (unsigned)chain_div13(1, N * ROUNDS);
}
static void chain_any(void *arg)
{
    (void)arg;
    sink = (unsigned)chain_div_any(1, N * ROUNDS, divisor);
}

int main(void)
{
    uint32_t s = 1;
    for (int i = 0; i < N; i++) {
        s = s * 1664525u + 1013904223u;
        values[i] = (int)s;
    }
    if (sum_div13(values, N) != sum_div_any(values, N, 13) ||
        chain_div13(1, 1000) != chain_div_any(1, 1000, 13))
        return 1;
    bench_header();
    bench("independent, by 13", independent_const, NULL, (double)N * ROUNDS);
    bench("independent, by d", independent_any, NULL, (double)N * ROUNDS);
    bench("chained, by 13", chain_const, NULL, (double)N * ROUNDS);
    bench("chained, by d", chain_any, NULL, (double)N * ROUNDS);
}
