#include "check.h"
unsigned dot(const unsigned *, const unsigned *, int);
unsigned dot_rs(int, const unsigned *, const unsigned *, size_t);

int main(void)
{
    static unsigned a[200], b[200];
    for (int n = 0; n <= 200; n++) {
        unsigned want = 0;
        for (int i = 0; i < n; i++) {
            a[i] = random_u32();
            b[i] = random_u32();
            want += a[i] * b[i];
        }
        CHECK_SAME(dot(a, b, n), want, n);
        for (int k = 0; k < 3; k++)
            CHECK_SAME(dot_rs(k, a, b, (size_t)n), want, n);
    }
    puts("ok");
}
