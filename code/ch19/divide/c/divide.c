#include <stddef.h>

// ANCHOR: third
double third(double x)
{
    return x / 3.0;
}
// ANCHOR_END: third

// ANCHOR: scale
void scale(double *a, size_t n, double by)
{
    for (size_t i = 0; i < n; i++)
        a[i] /= by;
}
// ANCHOR_END: scale
