#include "check.h"
void count_equal(int *, const int *, int, int);

int main(void)
{
    int a[100];
    for (int n = 0; n <= 100; n++) {
        int want = 0, got = -1;
        for (int i = 0; i < n; i++)
            want += (a[i] = (int)(random_u32() % 4)) == 2;
        count_equal(&got, a, n, 2);
        CHECK_SAME(got, want, n);
    }
    return 0;
}
