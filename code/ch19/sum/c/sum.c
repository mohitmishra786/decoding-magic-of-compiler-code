#include <stddef.h>

// ANCHOR: simple
float sum_simple(const float *a, size_t n)
{
    float sum = 0;
    for (size_t i = 0; i < n; i++)
        sum += a[i];
    return sum;
}
// ANCHOR_END: simple

// ANCHOR: kahan
float sum_kahan(const float *a, size_t n)
{
    float sum = 0, lost = 0;
    for (size_t i = 0; i < n; i++) {
        float next = a[i] - lost;
        float bigger = sum + next;
        lost = (bigger - sum) - next;
        sum = bigger;
    }
    return sum;
}
// ANCHOR_END: kahan
