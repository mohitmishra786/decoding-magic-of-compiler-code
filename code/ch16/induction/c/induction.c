#include <stddef.h>

// ANCHOR: table
void table(int *a, size_t n, int step)
{
    for (size_t i = 0; i < n; i++)
        a[i] = (int)i * step + 5;
}
// ANCHOR_END: table

// ANCHOR: two
long sum_index(const int *a, size_t n)
{
    long sum = 0;
    for (size_t i = 0; i < n; i++)
        sum += a[i];
    return sum;
}

long sum_pointer(const int *a, size_t n)
{
    long sum = 0;
    for (const int *p = a, *end = a + n; p != end; p++)
        sum += *p;
    return sum;
}
// ANCHOR_END: two
