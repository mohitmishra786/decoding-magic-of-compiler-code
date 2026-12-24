/* Exercise 1: brighten() and darken() share one loop, which gets the operation as
 * a pointer to a function. Neither becomes vector code. Change this file so that
 * both do, with GCC and with Clang at -O2. Keep one loop in the source and
 * the attribute of apply_any, which other files call. */
#include <stddef.h>

__attribute__((noinline))
void apply_any(int *a, size_t n, int (*operation)(int))
{
    for (size_t i = 0; i < n; i++)
        a[i] = operation(a[i]);
}

static int lighter(int x) { return x + ((255 - x) >> 2); }
static int darker(int x) { return x - ((x + 3) >> 2); }

void brighten(int *a, size_t n) { apply_any(a, n, lighter); }
void darken(int *a, size_t n) { apply_any(a, n, darker); }
