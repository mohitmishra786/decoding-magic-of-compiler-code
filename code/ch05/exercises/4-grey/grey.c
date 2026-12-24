/* Exercise 4: convert pixels of 3 bytes (red, green, blue) to one grey byte.
 * This version works on blocks of 8 pixels, and it handles the end of the row
 * wrongly. Find the bytes that it touches and should not. Repair it so that it
 * still works in blocks. */
#include <stdint.h>

static void block(uint8_t *restrict grey, const uint8_t *restrict rgb)
{
    for (int i = 0; i < 8; i++)
        grey[i] = (uint8_t)((77 * rgb[3 * i] + 150 * rgb[3 * i + 1]
                             + 29 * rgb[3 * i + 2]) >> 8);
}

void to_grey(uint8_t *restrict grey, const uint8_t *restrict rgb, int n)
{
    for (int i = 0; i < n; i += 8)
        block(grey + i, rgb + 3 * i);
}
