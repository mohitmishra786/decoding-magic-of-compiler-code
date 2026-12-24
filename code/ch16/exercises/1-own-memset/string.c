/* Exercise 1: a small system without a C library brings its own memset and memcpy.
 * With GCC at -O2 this file never returns from either. Repair it so that it works
 * with GCC and Clang at -O2, for every caller who compiles it with these flags. Keep
 * simple loops, and add no option to the command. */
#include <stddef.h>

void *memset(void *to, int byte, size_t n)
{
    unsigned char *p = to;
    for (size_t i = 0; i < n; i++)
        p[i] = (unsigned char)byte;
    return to;
}

void *memcpy(void *restrict to, const void *restrict from, size_t n)
{
    unsigned char *restrict p = to;
    const unsigned char *restrict q = from;
    for (size_t i = 0; i < n; i++)
        p[i] = q[i];
    return to;
}
