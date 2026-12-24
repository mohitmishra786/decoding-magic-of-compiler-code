#include "check.h"
uint32_t replace_low(uint32_t *, uint16_t);

int main(void)
{
    for (int i = 0; i < 100000; i++) {
        uint32_t x = check_input(i), word = x;
        uint16_t low = (uint16_t)(i * 7 + 1);
        uint32_t want = (x & 0xFFFF0000u) | low;
        CHECK_SAME(replace_low(&word, low), want, x);
        CHECK_SAME(word, want, x);
    }
    return 0;
}
