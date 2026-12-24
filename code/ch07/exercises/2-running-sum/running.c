/* Exercise 2: a[i] becomes the sum of a[0] to a[i]. Each round needs the
 * result of the one before, so this parallel loop is wrong. Write a correct
 * parallel version. It needs two passes. */
#include <omp.h>

void running_sum(unsigned *a, int n)
{
#pragma omp parallel for
    for (int i = 1; i < n; i++)
        a[i] += a[i - 1];
}
