#include "check.h"
int smallest_shift(uint32_t d, uint32_t max);

/* Try every x. */
static int works(uint32_t d, uint32_t max, int s)
{
    uint64_t m = ((UINT64_C(1) << s) + d - 1) / d;
    for (uint64_t x = 0; x <= max; x++)
        if ((x * m) >> s != x / d)
            return 0;
    return 1;
}

int main(void)
{
    static const uint32_t limits[] = {99, 255, 1000, 4095};
    for (uint32_t d = 1; d <= 100; d++)
        for (int i = 0; i < 4; i++) {
            if (limits[i] < d - 1)
                continue;
            int want = 0;
            while (!works(d, limits[i], want))
                want++;
            CHECK_SAME(smallest_shift(d, limits[i]), want, d);
        }
    CHECK_SAME(smallest_shift(13, 0x7FFFFFFF), 34, 13);
    CHECK_SAME(smallest_shift(3, 0x7FFFFFFF), 31, 3);
    CHECK_SAME(smallest_shift(8, 0x7FFFFFFF), 3, 8);
    return 0;
}
