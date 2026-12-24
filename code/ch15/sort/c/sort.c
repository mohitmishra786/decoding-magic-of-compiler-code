#include <stdlib.h>

// ANCHOR: qsort
static int compare(const void *p, const void *q)
{
    int x = *(const int *)p, y = *(const int *)q;
    return (x > y) - (x < y);
}

void sort_c(int *a, size_t n)
{
    qsort(a, n, sizeof *a, compare);
}
// ANCHOR_END: qsort
