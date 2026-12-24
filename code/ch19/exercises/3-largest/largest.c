/* Exercise 3: the largest of n numbers, at least one. The numbers are never NaN, and it
 * does not matter which zero comes out. Say so in the source, so that Clang uses vector
 * instructions at -O2 without any option for floating-point numbers. */
#include <stddef.h>

float largest(const float *a, size_t n)
{
    float best = a[0];
    for (size_t i = 1; i < n; i++)
        if (a[i] > best)
            best = a[i];
    return best;
}
