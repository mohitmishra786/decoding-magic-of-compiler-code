#include <math.h>
#include <stddef.h>
#include <stdint.h>
#include <string.h>

// ANCHOR: is
int is_missing(double x)
{
    return isnan(x);
}
// ANCHOR_END: is

// ANCHOR: mean
double mean_present(const double *a, size_t n)
{
    double sum = 0;
    size_t present = 0;
    for (size_t i = 0; i < n; i++)
        if (!isnan(a[i])) {
            sum += a[i];
            present++;
        }
    return present ? sum / (double)present : 0;
}
// ANCHOR_END: mean
