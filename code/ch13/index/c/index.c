#include <stddef.h>

// ANCHOR: index
int sum_int(const int *a, int start, int n)
{
    int sum = 0;
    for (int i = 0; i < n; i++)
        sum += a[start + i];
    return sum;
}

int sum_unsigned(const int *a, unsigned start, unsigned n)
{
    int sum = 0;
    for (unsigned i = 0; i < n; i++)
        sum += a[start + i];
    return sum;
}

int sum_size(const int *a, size_t start, size_t n)
{
    int sum = 0;
    for (size_t i = 0; i < n; i++)
        sum += a[start + i];
    return sum;
}
// ANCHOR_END: index
