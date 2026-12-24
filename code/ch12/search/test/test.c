#include "check.h"
int linear_exit(const int *, int, int), linear_count(const int *, int, int);
int binary_branch(const int *, int, int), binary_steps(const int *, int, int);
size_t search_from_c(const int *, size_t, int);

int main(void)
{
    static int a[200];
    for (int round = 0; round < 50; round++) {
        for (int i = 0; i < 200; i++)
            a[i] = (i ? a[i - 1] : -100) + (int)(random_u32() % 3);
        for (int n = 0; n <= 200; n++)
            for (int x = -102; x < 310; x += 1 + (int)(random_u32() % 5)) {
                int want = 0;
                while (want < n && a[want] < x)
                    want++;
                CHECK_SAME(linear_exit(a, n, x), want, n);
                CHECK_SAME(linear_count(a, n, x), want, n);
                CHECK_SAME(binary_branch(a, n, x), want, n);
                CHECK_SAME(binary_steps(a, n, x), want, n);
                CHECK_SAME(search_from_c(a, (size_t)n, x), want, n);
            }
    }
    puts("ok");
}
