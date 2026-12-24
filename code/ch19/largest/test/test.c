#include "check.h"
float largest(const float *, size_t), ref_largest(const float *, size_t);

int main(void)
{
    static float a[300];
    for (size_t n = 1; n < 300; n++) {
        for (size_t i = 0; i < n; i++)
            a[i] = (float)(random_u32() % 100000) - 50000;
        CHECK_SAME(largest(a, n), ref_largest(a, n), n);
    }
    puts("ok");
}
