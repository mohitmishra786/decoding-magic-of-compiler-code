#include "check.h"
float sum_simple(const float *, size_t), ref_sum_simple(const float *, size_t);
float sum_kahan(const float *, size_t);
float sum_algebraic_rs(const float *, size_t), sum_simple_rs(const float *, size_t);

int main(void)
{
    static float a[1 << 20];
    for (size_t n = 0; n < 300; n++) {
        for (size_t i = 0; i < n; i++)
            a[i] = (float)(random_u32() % 100000) / 7;
        CHECK_SAME(sum_simple(a, n) == ref_sum_simple(a, n), 1, n);
        CHECK_SAME(sum_simple_rs(a, n) == ref_sum_simple(a, n), 1, n);
        double exact = 0;
        for (size_t i = 0; i < n; i++)
            exact += a[i];
        double error = sum_kahan(a, n) - exact, other = sum_algebraic_rs(a, n) - exact;
        CHECK_SAME(error * error <= exact * exact * 1e-13, 1, n);
        CHECK_SAME(other * other <= exact * exact * 1e-10, 1, n);
    }
    for (size_t i = 0; i < 1 << 20; i++)
        a[i] = 0.1f;
    double error = sum_kahan(a, 1 << 20) - 104857.6015625;
    CHECK_SAME(error < 0.01 && error > -0.01, 1, 0);
    puts("ok");
}
