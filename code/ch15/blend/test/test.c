#include "check.h"
void row(int *, const int *, const int *, size_t), row_apart(int *, const int *, const int *, size_t);
void ref_row(int *, const int *, const int *, size_t), row_rs_c(int *, const int *, const int *, size_t);

int main(void)
{
    static int a[70], b[70], x[70], y[70], z[70], want[70];
    for (int round = 0; round < 2000; round++) {
        size_t n = random_u32() % 70;
        for (size_t i = 0; i < n; i++) {
            a[i] = (int)(random_u32() % 20001) - 10000;
            b[i] = (int)(random_u32() % 20001) - 10000;
        }
        row(x, a, b, n), row_apart(y, a, b, n), row_rs_c(z, a, b, n), ref_row(want, a, b, n);
        for (size_t i = 0; i < n; i++) {
            CHECK_SAME(x[i], want[i], i);
            CHECK_SAME(y[i], want[i], i);
            CHECK_SAME(z[i], want[i], i);
        }
    }
    puts("ok");
}
