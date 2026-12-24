#include "check.h"
int total(const int *, int);

int main(void)
{
    static int a[300];
    for (int round = 0; round < 3000; round++) {
        int n = (int)(random_u32() % 300), want = 0;
        for (int i = 0; i < n; i++)
            want += a[i] = (int)(random_u32() % 100000);
        CHECK_SAME(total(a, n), want, n);
        if (n) {
            a[random_u32() % (unsigned)n] = -1 - (int)(random_u32() % 5);
            CHECK_SAME(total(a, n), -1, n);
        }
    }
    return 0;
}
