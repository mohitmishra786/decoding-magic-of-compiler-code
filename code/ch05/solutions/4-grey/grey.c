/* The last block starts before the end of the row and writes up to 7 bytes
 * past it. Blocks may only run while 8 whole pixels are left. The remaining
 * pixels go through a scalar loop, the tail that a compiler also generates.
 *
 * Common wrong answer: round n up and make the output buffer longer. The
 * function then depends on every caller, and it still reads past the input. */
#include <stdint.h>

static inline uint8_t pixel(const uint8_t *rgb)
{
    return (uint8_t)((77 * rgb[0] + 150 * rgb[1] + 29 * rgb[2]) >> 8);
}

static void block(uint8_t *restrict grey, const uint8_t *restrict rgb)
{
    for (int i = 0; i < 8; i++)
        grey[i] = pixel(rgb + 3 * i);
}

void to_grey(uint8_t *restrict grey, const uint8_t *restrict rgb, int n)
{
    int i = 0;
    for (; i + 8 <= n; i += 8)
        block(grey + i, rgb + 3 * i);
    for (; i < n; i++)
        grey[i] = pixel(rgb + 3 * i);
}
