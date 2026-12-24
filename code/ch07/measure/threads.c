/* Serial against parallel for growing arrays, counters on shared and separate
 * lines, and three schedules for uneven work. */
#include "../../common/bench.h"
#include <omp.h>
#include <stdatomic.h>

struct together { atomic_long n; };
struct apart { _Alignas(64) atomic_long n; };
void scale_serial(float *, float, int), scale(float *, float, int);
void count_together(struct together *, long), count_apart(struct apart *, long);

static float *a;
static int n, repeat;
static struct together near[4];
static struct apart far[4];
static volatile double sink;
enum { ROUNDS = 1000000, ROWS = 4000 };

static void serial(void *u) { (void)u; for (int r = 0; r < repeat; r++) scale_serial(a, 1.0f, n); }
static void parallel(void *u) { (void)u; for (int r = 0; r < repeat; r++) scale(a, 1.0f, n); }

static void shared_line(void *u)
{
    (void)u;
#pragma omp parallel
    count_together(&near[omp_get_thread_num()], ROUNDS);
}
static void own_line(void *u)
{
    (void)u;
#pragma omp parallel
    count_apart(&far[omp_get_thread_num()], ROUNDS);
}

// ANCHOR: triangle
static double row(int i)
{
    double sum = 0;
    for (int j = 0; j < i; j++)
        sum += 1.0 / (1 + i + j);
    return sum;
}

static void triangle(void *unused)
{
    (void)unused;
    double sum = 0;
#pragma omp parallel for schedule(runtime) reduction(+:sum)
    for (int i = 0; i < ROWS; i++)
        sum += row(i);
    sink = sum;
}
// ANCHOR_END: triangle

int main(void)
{
    static const int sizes[] = {100, 1000, 10000, 100000, 1000000, 20000000};
    int cores = omp_get_num_procs();
    a = aligned_alloc(64, sizeof *a * 20000000);
    for (int i = 0; i < 20000000; i++)
        a[i] = 1;
    printf("%d processors\n", cores);
    bench_header();
    for (int k = 0; k < 6; k++) {
        char name[40];
        n = sizes[k];
        repeat = n < 100000 ? 1000 : n < 1000000 ? 100 : 1;
        snprintf(name, sizeof name, "%d, serial", n);
        bench(name, serial, 0, repeat);
        for (int t = 2; t <= 4; t += 2) {
            omp_set_num_threads(t);
            snprintf(name, sizeof name, "%d, %d threads", n, t);
            bench(name, parallel, 0, repeat);
        }
    }
    for (int t = 1; t <= 4; t *= 2) {
        char name[40];
        omp_set_num_threads(t);
        snprintf(name, sizeof name, "one line, %d threads", t);
        bench(name, shared_line, 0, ROUNDS);
        snprintf(name, sizeof name, "own lines, %d threads", t);
        bench(name, own_line, 0, ROUNDS);
    }
    omp_set_num_threads(4);
    omp_set_schedule(omp_sched_static, 0);
    bench("static blocks", triangle, 0, 1);
    omp_set_schedule(omp_sched_static, 1);
    bench("static, 1 row", triangle, 0, 1);
    omp_set_schedule(omp_sched_dynamic, 16);
    bench("dynamic, 16 rows", triangle, 0, 1);
    omp_set_num_threads(1);
    bench("one thread", triangle, 0, 1);
}
