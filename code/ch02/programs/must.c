#include <stdio.h>
#include <stdlib.h>

// ANCHOR: deep
long count_down(long n, long steps)
{
    if (n == 0)
        return steps;
    __attribute__((musttail)) return count_down(n - 1, steps + 1);
}
// ANCHOR_END: deep

int main(int argc, char **argv)
{
    printf("%ld\n", count_down(argc > 1 ? atol(argv[1]) : 1, 0));
}
