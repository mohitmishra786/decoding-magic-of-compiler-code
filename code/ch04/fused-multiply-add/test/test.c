/* Fused and separate rounding may differ, so compare with the exact value
 * computed in long double, and allow one unit in the last place per step. */
#include "check.h"
float polynomial(float), polynomial_rs(float), polynomial_fused_rs(float);

int main(void)
{
    for (int i = 0; i < CHECK_RANDOM; i++) {
        float x = (float)random_u32() / 4294967296.0f * 200.0f;
        long double want = 3.0L * x * x + 2.0L * x + 1.0L;
        long double limit = want * 4 / 16777216.0L;
        float got[] = {polynomial(x), polynomial_rs(x), polynomial_fused_rs(x)};
        for (int k = 0; k < 3; k++) {
            long double error = got[k] - want;
            if (error > limit || error < -limit) {
                printf("version %d, x = %.9g: got %.9g\n", k, x, got[k]);
                return 1;
            }
        }
    }
    puts("ok");
}
