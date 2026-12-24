#include <stddef.h>
#ifdef __clang__
#define APART __attribute__((noinline))
#else
#define APART __attribute__((noipa))
#endif

// ANCHOR: blend
static int blend(int a, int b)
{
    return (3 * a + 5 * b + 4) >> 3;
}

void row(int *restrict out, const int *restrict a,
         const int *restrict b, size_t n)
{
    for (size_t i = 0; i < n; i++)
        out[i] = blend(a[i], b[i]);
}
// ANCHOR_END: blend

/* The same with a call that stays. */
APART int blend_apart(int a, int b)
{
    return blend(a, b);
}

void row_apart(int *restrict out, const int *restrict a,
               const int *restrict b, size_t n)
{
    for (size_t i = 0; i < n; i++)
        out[i] = blend_apart(a[i], b[i]);
}
