/* Sort a copy and take the element in the middle. For even n the index
 * (n - 1) / 2 is the lower of the two middle values.
 *
 * Common wrong answer: a comparison function that returns (int)(a - b). For
 * times that differ by less than 1 ns the difference becomes 0, and the
 * order is wrong. */
#include <stdlib.h>
#include <string.h>

static int order(const void *a, const void *b)
{
    double x = *(const double *)a, y = *(const double *)b;
    return (x > y) - (x < y);
}

double median(const double *ns, int n)
{
    double sorted[1000];
    memcpy(sorted, ns, sizeof sorted[0] * (size_t)n);
    qsort(sorted, (size_t)n, sizeof sorted[0], order);
    return sorted[(n - 1) / 2];
}
