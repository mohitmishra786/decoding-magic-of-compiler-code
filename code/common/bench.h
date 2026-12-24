/* Time a function: warm up, repeat, report the median and the spread.
 * On Linux it also counts user-mode cycles and instructions when the
 * machine allows it.
 * Include it before any other header. */
#ifndef BENCH_H
#define BENCH_H
#ifndef _GNU_SOURCE
#define _GNU_SOURCE
#endif
#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <time.h>
#include <unistd.h>
#ifdef __linux__
#include <linux/perf_event.h>
#include <sys/ioctl.h>
#include <sys/syscall.h>
#endif

#ifdef __linux__
#define BENCH_CYCLES PERF_COUNT_HW_CPU_CYCLES
#define BENCH_INSTRUCTIONS PERF_COUNT_HW_INSTRUCTIONS
#else
#define BENCH_CYCLES 0
#define BENCH_INSTRUCTIONS 1
#endif

enum { BENCH_RUNS = 31, BENCH_WARMUP = 5 };

static inline double bench_seconds(void)
{
    struct timespec t;
    clock_gettime(CLOCK_MONOTONIC, &t);
    return (double)t.tv_sec + (double)t.tv_nsec * 1e-9;
}

// ANCHOR: counter
static inline int bench_open(uint64_t event)
{
#ifdef __linux__
    struct perf_event_attr a;
    memset(&a, 0, sizeof a);
    a.size = sizeof a;
    a.type = PERF_TYPE_HARDWARE;
    a.config = event; /* for example PERF_COUNT_HW_CPU_CYCLES */
    a.exclude_kernel = 1;
    a.exclude_hv = 1;
    return (int)syscall(SYS_perf_event_open, &a, 0, -1, -1, 0);
#else
    (void)event;
    return -1;
#endif
}
// ANCHOR_END: counter

static inline int bench_read(int fd, uint64_t *value)
{
    return fd >= 0 && read(fd, value, sizeof *value) == sizeof *value;
}

static inline int bench_order(const void *a, const void *b)
{
    double x = *(const double *)a, y = *(const double *)b;
    return (x > y) - (x < y);
}

/* Run work(arg) and print one line: median, minimum and maximum time for
 * each of its `count` operations, and the median cycles and instructions. */
static inline void bench(const char *name, void (*work)(void *), void *arg, double count)
{
    enum { CYCLES, INSTRUCTIONS, EVENTS };
    static const uint64_t events[EVENTS] = {BENCH_CYCLES, BENCH_INSTRUCTIONS};
    double ns[BENCH_RUNS], seen[EVENTS][BENCH_RUNS];
    int fd[EVENTS], counted[EVENTS] = {0};
    for (int e = 0; e < EVENTS; e++)
        fd[e] = bench_open(events[e]);
    for (int run = -BENCH_WARMUP; run < BENCH_RUNS; run++) {
        uint64_t before[EVENTS] = {0}, after[EVENTS] = {0};
        int ok[EVENTS];
        for (int e = 0; e < EVENTS; e++)
            ok[e] = bench_read(fd[e], &before[e]);
        double start = bench_seconds();
        work(arg);
        double stop = bench_seconds();
        for (int e = 0; e < EVENTS; e++)
            ok[e] = ok[e] && bench_read(fd[e], &after[e]) && after[e] > before[e];
        if (run < 0)
            continue;
        ns[run] = (stop - start) * 1e9 / count;
        for (int e = 0; e < EVENTS; e++) {
            seen[e][run] = (double)(after[e] - before[e]) / count;
            counted[e] += ok[e];
        }
    }
    qsort(ns, BENCH_RUNS, sizeof *ns, bench_order);
    printf("%-24s %8.2f %8.2f %8.2f", name, ns[BENCH_RUNS / 2], ns[0], ns[BENCH_RUNS - 1]);
    for (int e = 0; e < EVENTS; e++) {
        if (fd[e] >= 0)
            close(fd[e]);
        qsort(seen[e], BENCH_RUNS, sizeof(double), bench_order);
        if (counted[e] == BENCH_RUNS)
            printf(" %8.2f", seen[e][BENCH_RUNS / 2]);
        else
            printf(" %8s", "none");
    }
    printf("\n");
}

static inline void bench_header(void)
{
    printf("%-24s %8s %8s %8s %8s %8s\n", "", "median", "min", "max", "cycles", "instr.");
    printf("%-24s %8s %8s %8s %8s %8s\n", "", "ns", "ns", "ns", "median", "median");
}
#endif
