/* The loop moves into a function that is always inlined. In brighten the pointer is
 * then a known constant, the call through it becomes a direct call, and that one is
 * inlined as well. apply_any stays for callers in other files, and its loop is
 * the same one.
 *
 * Common wrong answer: static on apply_any. The other files need the function.
 * Another one: remove noinline. GCC and Clang then decide by size, and a longer
 * loop would lose its vector code again without a word. */
#include <stddef.h>

__attribute__((always_inline))
static inline void apply(int *a, size_t n, int (*operation)(int))
{
    for (size_t i = 0; i < n; i++)
        a[i] = operation(a[i]);
}

__attribute__((noinline))
void apply_any(int *a, size_t n, int (*operation)(int))
{
    apply(a, n, operation);
}

static int lighter(int x) { return x + ((255 - x) >> 2); }
static int darker(int x) { return x - ((x + 3) >> 2); }

void brighten(int *a, size_t n) { apply(a, n, lighter); }
void darken(int *a, size_t n) { apply(a, n, darker); }
