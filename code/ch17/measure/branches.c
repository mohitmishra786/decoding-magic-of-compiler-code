/* Time the examples of chapter 17. */
#include "../../common/bench.h"
size_t keep_if(int *restrict, const int *restrict, size_t), keep_always(int *restrict, const int *restrict, size_t);
int days(int), step(int, int);

enum { N = 1 << 18 };
static int numbers[N], out[N];
static uint8_t ops[N];
static volatile size_t sink;
static uint32_t state = 1;

static uint32_t next(void)
{
    state ^= state << 13, state ^= state >> 17, state ^= state << 5;
    return state;
}
static int by_value(const void *p, const void *q)
{
    int a = *(const int *)p, b = *(const int *)q;
    return (a > b) - (a < b);
}
static void keep(void *f) { sink = ((size_t (*)(int *restrict, const int *restrict, size_t))(uintptr_t)f)(out, numbers, N); }
static void lookups(void *unused)
{
    int sum = 0;
    (void)unused;
    for (int i = 0; i < N; i++)
        sum += days(ops[i]);
    sink = (size_t)sum;
}
static void steps(void *unused)
{
    unsigned sum = 0;
    (void)unused;
    for (int i = 0; i < N; i++)
        sum += (unsigned)step(ops[i], i & 1023);
    sink = sum;
}
/* Of 64 numbers, `share` are positive. */
static void fill(uint32_t share)
{
    for (int i = 0; i < N; i++) {
        int value = (int)(next() >> 8) + 1;
        numbers[i] = next() % 64 < share ? value : -value;
    }
}

int main(void)
{
    char name[40];
    bench_header();
    fill(32);
    bench("random, jump", keep, (void *)(uintptr_t)keep_if, N);
    bench("random, no jump", keep, (void *)(uintptr_t)keep_always, N);
    qsort(numbers, N, sizeof *numbers, by_value);
    bench("sorted, jump", keep, (void *)(uintptr_t)keep_if, N);
    bench("sorted, no jump", keep, (void *)(uintptr_t)keep_always, N);
    for (uint32_t share = 0; share <= 64; share += share == 0 ? 1 : share < 8 ? share : 8) {
        fill(share);
        snprintf(name, sizeof name, "%u of 64, jump", share);
        bench(name, keep, (void *)(uintptr_t)keep_if, N);
        snprintf(name, sizeof name, "%u of 64, no jump", share);
        bench(name, keep, (void *)(uintptr_t)keep_always, N);
    }
    for (int i = 0; i < N; i++)
        ops[i] = (uint8_t)(next() % 12 + 1);
    bench("days, random", lookups, 0, N);
    for (int i = 0; i < N; i++)
        ops[i] = (uint8_t)(i % 12 + 1);
    bench("days, in order", lookups, 0, N);
    for (int i = 0; i < N; i++)
        ops[i] = (uint8_t)(next() % 6);
    bench("step, random", steps, 0, N);
    for (int i = 0; i < N; i++)
        ops[i] = (uint8_t)(i % 6);
    bench("step, in order", steps, 0, N);
}
