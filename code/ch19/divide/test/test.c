#include "check.h"
double third(double);
void scale(double *, size_t, double);

int main(void)
{
    double a[100];
    for (int x = -30000; x <= 30000; x += 3)
        CHECK_SAME(third(x), x / 3, x);
    for (size_t n = 0; n < 100; n++) {
        for (size_t i = 0; i < 100; i++)
            a[i] = (double)i * 7;
        scale(a, n, 7);
        for (size_t i = 0; i < 100; i++)
            CHECK_SAME(a[i], i < n ? i : i * 7, n);
    }
    puts("ok");
}
