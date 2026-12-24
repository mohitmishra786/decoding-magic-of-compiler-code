/* Clear the sign of a float through an int pointer. */
#include <stdio.h>

// ANCHOR: pun
__attribute__((noinline))
float make_positive(float *x)
{
    if (*x < 0)
        *(unsigned *)x ^= 0x80000000u;
    return *x;
}
// ANCHOR_END: pun

int main(void)
{
    float x = -0.75f;
    float result = make_positive(&x);
    printf("returned %.2f, stored %.2f\n", result, x);
}
