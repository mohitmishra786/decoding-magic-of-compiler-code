/* Eight results are kept side by side, and at the end the largest of them is found. This is
 * another order, and the source says so. The compiler has nothing to prove any more. Each
 * step has the form a > b ? a : b, which is exactly what maxps does, NaN and zeros
 * included.
 *
 * Common wrong answer: fmaxf. It returns the other number if one is NaN, and maxps does
 * not. So it needs more instructions or a call.
 *
 * #pragma omp simd reduction(max:best) with -fopenmp-simd says the same in one line. */
#include <stddef.h>

float largest(const float *a, size_t n)
{
    float best[8];
    size_t i = 0;
    for (int k = 0; k < 8; k++)
        best[k] = a[0];
    for (; i + 8 <= n; i += 8)
        for (int k = 0; k < 8; k++)
            best[k] = a[i + (size_t)k] > best[k] ? a[i + (size_t)k] : best[k];
    for (; i < n; i++)
        best[0] = a[i] > best[0] ? a[i] : best[0];
    for (int k = 1; k < 8; k++)
        best[0] = best[k] > best[0] ? best[k] : best[0];
    return best[0];
}
