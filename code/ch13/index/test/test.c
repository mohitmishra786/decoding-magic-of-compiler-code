#include "check.h"
int sum_int(const int *, int, int), sum_unsigned(const int *, unsigned, unsigned), sum_size(const int *, size_t, size_t);

int main(void)
{
    static int a[200];
    for (int i = 0; i < 200; i++)
        a[i] = (int)(random_u32() % 1000);
    for (int start = 0; start < 100; start++)
        for (int n = 0; n < 100; n++) {
            int want = 0;
            for (int i = 0; i < n; i++)
                want += a[start + i];
            CHECK_SAME(sum_int(a, start, n), want, n);
            CHECK_SAME(sum_unsigned(a, (unsigned)start, (unsigned)n), want, n);
            CHECK_SAME(sum_size(a, (size_t)start, (size_t)n), want, n);
        }
    puts("ok");
}
