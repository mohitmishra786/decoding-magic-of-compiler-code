/* How often does the recursive function run? Compiled without optimization, so
 * that each call in the source is one call. */
#include <stdio.h>

static unsigned long long calls;

static unsigned fibonacci(unsigned n)
{
    calls++;
    if (n < 2)
        return n;
    return fibonacci(n - 1) + fibonacci(n - 2);
}

int main(void)
{
    for (unsigned n = 10; n <= 40; n += 10) {
        calls = 0;
        unsigned f = fibonacci(n);
        printf("fibonacci(%u) = %9u, %9llu calls\n", n, f, calls);
    }
}
