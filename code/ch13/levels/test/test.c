#include "check.h"
void add_to(int *, const int *, int), add_1024(int *, const int *), by_flag(int *, const int *, int, int);

int main(void)
{
    static int a[1024], b[1024], c[1024], old[1024];
    for (int n = 0; n < 100; n++) {
        for (int i = 0; i < 1024; i++)
            old[i] = a[i] = c[i] = (int)(random_u32() % 1000), b[i] = (int)(random_u32() % 1000);
        add_to(a, b, n);
        by_flag(c, b, n, n & 1);
        for (int i = 0; i < 1024; i++) {
            CHECK_SAME(a[i], old[i] + (i < n ? b[i] : 0), i);
            CHECK_SAME(c[i], old[i] + (i < n ? (n & 1 ? -b[i] : b[i]) : 0), i);
            a[i] = old[i];
        }
        add_1024(a, b);
        for (int i = 0; i < 1024; i++)
            CHECK_SAME(a[i], old[i] + b[i], i);
    }
    puts("ok");
}
