/* A double has 29 more bits than a float. The rounding of each addition happens far behind
 * the last digit of the float result, so no correction is needed. The compiler may reorder
 * this sum as it likes, and it does, with vector instructions.
 *
 * The correction can also be protected. GCC has #pragma GCC optimize("no-associative-math")
 * and Clang has #pragma clang fp reassociate(off). That is right for numbers of type
 * double, where no larger type is at hand. Better still is to compile that file without
 * -ffast-math.
 *
 * Common wrong answer: volatile for `lost`. It works, and every round then goes through
 * memory. */
#include <stddef.h>

float sum(const float *a, size_t n)
{
    double sum = 0;
    for (size_t i = 0; i < n; i++)
        sum += (double)a[i];
    return (float)sum;
}
