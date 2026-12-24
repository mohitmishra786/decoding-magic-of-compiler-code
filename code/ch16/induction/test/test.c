#include "check.h"
void table(int *, size_t, int);
long sum_index(const int *, size_t), sum_pointer(const int *, size_t);

int main(void)
{
    static int a[300];
    for (size_t n = 0; n < 300; n++) {
        int step = (int)(random_u32() % 2001) - 1000;
        long want = 0;
        table(a, n, step);
        for (size_t i = 0; i < n; i++) {
            CHECK_SAME(a[i], (int)i * step + 5, i);
            want += a[i];
        }
        CHECK_SAME(sum_index(a, n), want, n);
        CHECK_SAME(sum_pointer(a, n), want, n);
    }
    puts("ok");
}
