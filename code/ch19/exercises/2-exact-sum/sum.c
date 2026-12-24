/* Exercise 2: the sum of many float numbers, with a correction for what each addition
 * loses. With -ffast-math the correction disappears. Make the result exact to the last
 * digits with GCC and Clang, at -O2 -ffast-math. */
#include <stddef.h>

float sum(const float *a, size_t n)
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
