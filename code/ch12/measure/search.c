/* Times of four searches over sorted arrays of growing size. First with random targets,
 * then with targets that repeat every 8 searches. Then two Fibonacci functions. */
#include "../../common/bench.h"

int linear_exit(const int *, int, int), linear_count(const int *, int, int);
int binary_branch(const int *, int, int), binary_steps(const int *, int, int);
unsigned fibonacci(unsigned), fibonacci_loop(unsigned);

enum { MOST = 1 << 22, SEARCHES = 4096 };
static int *a, targets[SEARCHES], n;
static volatile int sink;

typedef int (*search)(const int *, int, int);
static search current;

// ANCHOR: chain
static void run(void *unused)
{
    (void)unused;
    int found = 0;
    for (int i = 0; i < SEARCHES; i++)
        found += current(a, n, targets[i]);
    sink = found;
}
// ANCHOR_END: chain

static void fib(void *f)
{
    sink = (int)((unsigned (*)(unsigned))(uintptr_t)f)(30);
}

int main(void)
{
    static const struct { const char *name; search f; int most; } all[] = {
        {"exit", linear_exit, 4096}, {"count", linear_count, 4096},
        {"branch", binary_branch, MOST}, {"steps", binary_steps, MOST},
    };
    a = malloc(MOST * sizeof *a);
    for (int i = 0; i < MOST; i++)
        a[i] = 2 * i;
    bench_header();
    for (int period = SEARCHES; period; period = period == SEARCHES ? 8 : 0)
        for (n = 4; n <= MOST; n *= n < 4096 ? 2 : 32) {
            unsigned r = 1;
            for (int i = 0; i < SEARCHES; i++) {
                r = r * 1664525 + 1013904223;
                targets[i] = i < period ? (int)((r >> 8) % (2u * (unsigned)n)) : targets[i - period];
            }
            for (int k = 0; k < 4; k++) {
                char name[60];
                if (n > all[k].most)
                    continue;
                current = all[k].f;
                snprintf(name, sizeof name, "%s, %s, n = %d", period == 8 ? "repeated" : "random", all[k].name, n);
                bench(name, run, 0, SEARCHES);
            }
        }
    bench("fibonacci(30), recursive", fib, (void *)(uintptr_t)fibonacci, 1);
    bench("fibonacci(30), loop", fib, (void *)(uintptr_t)fibonacci_loop, 1);
}
