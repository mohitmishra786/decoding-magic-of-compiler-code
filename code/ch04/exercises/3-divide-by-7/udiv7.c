/* Exercise 3: divide any 32-bit number by 7 with one 64-bit multiplication,
 * shifts, + and -. No / and no %, and no 128-bit type.
 *
 * This attempt rounds 2^34 / 7 up, in the way that works for 13 and a
 * signed x. It is right for small x. Find where it breaks and why. */
#include <stdint.h>

uint32_t udiv7(uint32_t x)
{
    return (uint32_t)(((uint64_t)x * 2454267027u) >> 34);
}
