/* The time of one call of sum_to for a small and a large n. The volatile
 * variables keep the compiler from merging or removing the calls. */
#include "../../common/bench.h"

int sum_to(int n);
static volatile int input, sink;

static void calls(void *arg)
{
    input = *(int *)arg;
    for (int i = 0; i < 100; i++)
        sink = sum_to(input);
}

int main(void)
{
    static int sizes[] = {100, 10000};
    static const char *names[] = {"n = 100", "n = 10000"};
    bench_header();
    for (int i = 0; i < 2; i++)
        bench(names[i], calls, &sizes[i], 100);
}
