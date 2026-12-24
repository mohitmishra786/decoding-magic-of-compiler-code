#include <stddef.h>

// ANCHOR: pair
int with_product(const int *a, size_t n, int x, int y)
{
    int sum = 0;
    for (size_t i = 0; i < n; i++)
        if (a[i] > 0)
            sum += a[i] ^ (x * y);
    return sum;
}

int with_quotient(const int *a, size_t n, int x, int y)
{
    int sum = 0;
    for (size_t i = 0; i < n; i++)
        if (a[i] > 0)
            sum += a[i] ^ (x / y);
    return sum;
}
// ANCHOR_END: pair

// ANCHOR: once
int quotient_once(const int *a, size_t n, int x, int y)
{
    int sum = 0;
    int quotient = y ? x / y : 0;
    for (size_t i = 0; i < n; i++)
        if (a[i] > 0)
            sum += a[i] ^ quotient;
    return sum;
}
// ANCHOR_END: once
