#include "check.h"
float largest(const float *, size_t);

int main(void)
{
    static float a[300];
    for (int round = 0; round < 3000; round++) {
        size_t n = 1 + random_u32() % 299;
        float want = -1e9f;
        for (size_t i = 0; i < n; i++) {
            a[i] = (float)(random_u32() % 100000) - 99999;
            want = a[i] > want ? a[i] : want;
        }
        CHECK_SAME(largest(a, n), want, n);
    }
    return 0;
}
