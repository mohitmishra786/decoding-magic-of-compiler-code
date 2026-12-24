/* The interpreter on the numbers below 30,000. */
#include "../../common/bench.h"
#include "../machine/c/machine.h"
#include "../machine/c/collatz.h"

static volatile long sink;

static void once(void *unused)
{
    (void)unused;
    sink = run(collatz, 30000);
}

/* The compiler may not guess the target, or it moves the work out of the
 * counted part. */
static void (*volatile again)(void *) = once;

/* How many jumps of one more run does the processor predict wrongly? */
static void print_misses(void)
{
#ifdef __linux__
    uint64_t before = 0, after = 0;
    int fd = bench_open(PERF_COUNT_HW_BRANCH_MISSES);
    int ok = bench_read(fd, &before);
    again(0);
    if (ok && bench_read(fd, &after) && after > before)
        printf("    wrong predictions: %.2f million\n", (double)(after - before) / 1e6);
#endif
}

int main(int count, char **arguments)
{
    if (count == 1)
        bench_header();
    bench(count > 1 ? arguments[1] : "machine", once, 0, 1);
    print_misses();
}
