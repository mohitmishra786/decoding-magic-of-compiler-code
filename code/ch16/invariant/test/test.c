#include "check.h"
int with_product(const int *, size_t, int, int), ref_with_product(const int *, size_t, int, int);
int with_quotient(const int *, size_t, int, int), quotient_once(const int *, size_t, int, int);

int main(void)
{
    static int a[100], none[100];
    for (size_t n = 0; n <= 100; n++) {
        for (size_t i = 0; i < n; i++)
            a[i] = (int)(random_u32() % 2001) - 1000;
        int x = (int)(random_u32() % 20001) - 10000, y = (int)(random_u32() % 200) + 1, want = 0;
        for (size_t i = 0; i < n; i++)
            want += a[i] > 0 ? a[i] ^ (x / y) : 0;
        CHECK_SAME(with_product(a, n, x, y), ref_with_product(a, n, x, y), n);
        CHECK_SAME(with_quotient(a, n, x, y), want, n);
        CHECK_SAME(quotient_once(a, n, x, y), want, n);
        /* No positive number, no division. */
        CHECK_SAME(with_quotient(none, n, x, 0), 0, n);
        CHECK_SAME(quotient_once(none, n, x, 0), 0, n);
    }
    puts("ok");
}
