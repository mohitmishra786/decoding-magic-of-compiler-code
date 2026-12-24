/* What a call costs, and what its removal makes possible. */
#include "../../common/bench.h"
#include <stdbool.h>

int cube(int), cube_apart(int);
void row(int *, const int *, const int *, size_t), row_scalar(int *, const int *, const int *, size_t);
void row_apart(int *, const int *, const int *, size_t);
void sort_c(int *, size_t), sort_lambda(int *, size_t), sort_pointer(int *, size_t, bool (*)(int, int));
unsigned calls_shared(unsigned), calls_copied(unsigned);

enum { N = 1024, MANY = 100000 };
static int a[N], b[N], out[N], *unsorted, *work;
static volatile int sink;
static volatile unsigned start = 1;

static void cubes(void *f)
{
    int x = (int)start;
    for (int i = 0; i < N; i++)
        x = ((int (*)(int))(uintptr_t)f)(x);
    sink = x;
}

static void rows(void *f)
{
    ((void (*)(int *, const int *, const int *, size_t))(uintptr_t)f)(out, a, b, N);
    sink = out[7];
}

static bool less(int x, int y) { return x < y; }
static bool (*volatile compare)(int, int) = less;

static void sorts(void *which)
{
    memcpy(work, unsorted, MANY * sizeof *work);
    switch (*(char *)which) {
    case 'c': sort_c(work, MANY); break;
    case 'p': sort_pointer(work, MANY, compare); break;
    case 'l': sort_lambda(work, MANY); break;
    }
    sink = work[5];
}

static void sites(void *f)
{
    sink = (int)((unsigned (*)(unsigned))(uintptr_t)f)(start);
}

int main(void)
{
    unsorted = malloc(MANY * sizeof *unsorted);
    work = malloc(MANY * sizeof *work);
    if (!unsorted || !work)
        return 1;
    unsigned r = 1;
    for (int i = 0; i < MANY; i++) {
        r = r * 1664525 + 1013904223;
        unsorted[i] = (int)(r ^ r >> 15);
        a[i % N] = (int)(r >> 20);
        b[i % N] = (int)(r >> 18);
    }
    bench_header();
    bench("cube, call and loop", cubes, (void *)(uintptr_t)cube_apart, N);
    bench("cube, inlined", cubes, (void *)(uintptr_t)cube, N);
    bench("row, with a call", rows, (void *)(uintptr_t)row_apart, N);
    bench("row, inlined, one by one", rows, (void *)(uintptr_t)row_scalar, N);
    bench("row, inlined, vectors", rows, (void *)(uintptr_t)row, N);
    bench("sort, qsort", sorts, "c", MANY);
    bench("sort, pointer", sorts, "p", MANY);
    bench("sort, lambda", sorts, "l", MANY);
    bench("1024 calls, one body", sites, (void *)(uintptr_t)calls_shared, 1024);
    bench("1024 bodies", sites, (void *)(uintptr_t)calls_copied, 1024);
}
