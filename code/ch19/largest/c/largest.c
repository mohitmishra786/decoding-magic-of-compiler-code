#include <stddef.h>

// ANCHOR: largest
float largest(const float *a, size_t n)
{
    float best = a[0];
    for (size_t i = 1; i < n; i++)
        if (a[i] > best)
            best = a[i];
    return best;
}
// ANCHOR_END: largest
