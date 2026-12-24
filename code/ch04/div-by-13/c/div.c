#include <stdint.h>

// ANCHOR: signed
int div13(int x)
{
    return x / 13;
}
// ANCHOR_END: signed

// ANCHOR: unsigned
uint32_t udiv13(uint32_t x)
{
    return x / 13;
}
// ANCHOR_END: unsigned

// ANCHOR: runtime
int div_any(int x, int d)
{
    return x / d;
}
// ANCHOR_END: runtime

// ANCHOR: remainder
int mod13(int x)
{
    return x % 13;
}
// ANCHOR_END: remainder

// ANCHOR: hand
int div13_by_hand(int x)
{
    int64_t product = (int64_t)x * 1321528399;
    int quotient = (int)(product >> 34);
    return quotient - (x >> 31);
}
// ANCHOR_END: hand
