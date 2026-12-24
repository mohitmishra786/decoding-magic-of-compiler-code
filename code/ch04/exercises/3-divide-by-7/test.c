#include "check.h"
uint32_t udiv7(uint32_t);

int main(void)
{
    for (int i = 0; i < CHECK_RANDOM; i++) {
        uint32_t x = check_input(i);
        CHECK_SAME(udiv7(x), x / 7, x);
        x = x / 7 * 7; /* the last value of one quotient and the first of the next */
        CHECK_SAME(udiv7(x), x / 7, x);
        CHECK_SAME(udiv7(x - 1), (x - 1) / 7, x - 1);
    }
    return 0;
}
