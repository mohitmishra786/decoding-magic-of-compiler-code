/* The two orders round differently, so compare within a few units in the
 * last place of the sum of the absolute terms. */
#include "check.h"
double horner(double, const double *), estrin(double, const double *);
double horner_rs(double, const double *);

int main(void)
{
    double c[8];
    for (int round = 0; round < CHECK_RANDOM; round++) {
        double x = random_u32() / 4294967296.0 * 4 - 2, size = 0, power = 1;
        for (int i = 0; i < 8; i++) {
            c[i] = random_u32() / 4294967296.0 - 0.5;
            size += (c[i] < 0 ? -c[i] : c[i]) * power;
            power *= x < 0 ? -x : x;
        }
        double limit = size * 32 / 9007199254740992.0;
        double a = horner(x, c), b[] = {estrin(x, c), horner_rs(x, c)};
        for (int k = 0; k < 2; k++)
            if (a - b[k] > limit || b[k] - a > limit) {
                printf("version %d: %.17g and %.17g\n", k, a, b[k]);
                return 1;
            }
    }
    puts("ok");
}
