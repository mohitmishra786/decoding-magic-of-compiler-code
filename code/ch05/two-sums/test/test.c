/* The numbers are small whole numbers, so every order gives the same sum. */
#include "check.h"
int sum_int(const int *, int), sum_int_rs(const int *, size_t);
float sum_float(const float *, int), sum_reordered(const float *, int);
float sum_float_rs(const float *, size_t), sum_lanes_rs(const float *, size_t);

int main(void)
{
    static int a[300];
    static float f[300];
    for (int n = 0; n <= 300; n++) {
        int want = 0;
        for (int i = 0; i < n; i++) {
            a[i] = (int)(random_u32() % 2001) - 1000;
            f[i] = (float)a[i];
            want += a[i];
        }
        CHECK_SAME(sum_int(a, n), want, n);
        CHECK_SAME(sum_int_rs(a, (size_t)n), want, n);
        CHECK_SAME(sum_float(f, n), want, n);
        CHECK_SAME(sum_reordered(f, n), want, n);
        CHECK_SAME(sum_float_rs(f, (size_t)n), want, n);
        CHECK_SAME(sum_lanes_rs(f, (size_t)n), want, n);
    }
    puts("ok");
}
