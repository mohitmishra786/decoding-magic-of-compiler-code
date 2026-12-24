/* Exercise 1: count the missing numbers in an array. A missing number is stored as NaN.
 * The whole project is compiled with -ffast-math, and you cannot change that. This version
 * always returns 0. */
#include <math.h>
#include <stddef.h>

size_t count_missing(const double *a, size_t n)
{
    size_t missing = 0;
    for (size_t i = 0; i < n; i++)
        missing += isnan(a[i]) != 0;
    return missing;
}
