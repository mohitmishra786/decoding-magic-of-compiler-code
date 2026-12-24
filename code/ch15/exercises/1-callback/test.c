#include "check.h"
void brighten(int *, size_t), darken(int *, size_t), apply_any(int *, size_t, int (*)(int));
static int twice(int x) { return 2 * x; }

int main(void)
{
    static int a[100], b[100];
    for (size_t n = 0; n < 100; n++) {
        for (size_t i = 0; i < n; i++)
            a[i] = b[i] = (int)(random_u32() % 256);
        brighten(a, n);
        for (size_t i = 0; i < n; i++) {
            CHECK_SAME(a[i], b[i] + ((255 - b[i]) >> 2), i);
            a[i] = b[i];
        }
        darken(a, n);
        for (size_t i = 0; i < n; i++) {
            CHECK_SAME(a[i], b[i] - ((b[i] + 3) >> 2), i);
            a[i] = b[i];
        }
        apply_any(a, n, twice);
        for (size_t i = 0; i < n; i++)
            CHECK_SAME(a[i], 2 * b[i], i);
    }
    return 0;
}
