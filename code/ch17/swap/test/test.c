#include "check.h"
typedef void swapper(uint32_t, uint32_t *, uint32_t *, size_t);
swapper swap_mask, swap_hidden;

int main(void)
{
    static swapper *const all[] = {swap_mask, swap_hidden};
    for (size_t n = 0; n < 60; n++)
        for (uint32_t secret = 0; secret < 2; secret++)
            for (int k = 0; k < 2; k++) {
                uint32_t a[60], b[60], x[60], y[60];
                for (size_t i = 0; i < 60; i++)
                    a[i] = x[i] = random_u32(), b[i] = y[i] = random_u32();
                all[k](secret, a, b, n);
                for (size_t i = 0; i < 60; i++) {
                    int swapped = secret && i < n;
                    CHECK_SAME(a[i], swapped ? y[i] : x[i], n);
                    CHECK_SAME(b[i], swapped ? x[i] : y[i], n);
                }
            }
    puts("ok");
}
