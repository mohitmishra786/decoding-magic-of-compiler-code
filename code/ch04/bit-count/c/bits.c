#include <stdint.h>

// ANCHOR: shift
int count_by_shift(uint32_t x)
{
    int count = 0;
    while (x) {
        count += x & 1;
        x >>= 1;
    }
    return count;
}
// ANCHOR_END: shift

// ANCHOR: clear
int count_by_clear(uint32_t x)
{
    int count = 0;
    while (x) {
        x &= x - 1;
        count++;
    }
    return count;
}
// ANCHOR_END: clear

// ANCHOR: swar
int count_swar(uint32_t x)
{
    x = x - ((x >> 1) & 0x55555555);
    x = (x & 0x33333333) + ((x >> 2) & 0x33333333);
    x = (x + (x >> 4)) & 0x0F0F0F0F;
    return (int)((x * 0x01010101) >> 24);
}
// ANCHOR_END: swar

// ANCHOR: builtin
int count_builtin(uint32_t x)
{
    return __builtin_popcount(x);
}
// ANCHOR_END: builtin
