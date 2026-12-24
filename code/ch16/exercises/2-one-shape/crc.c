/* Exercise 2: this checksum goes through the bits of each byte one after the other.
 * GCC 16.2 replaces the inner loop by a table, and Clang 23.1.8 does not. Write the
 * loop so that both do it at -O2. Do not write a table of your own. */
#include <stddef.h>
#include <stdint.h>

uint16_t crc_ccitt(uint16_t crc, const uint8_t *p, size_t n)
{
    for (size_t k = 0; k < n; k++) {
        crc = (uint16_t)(crc ^ p[k] << 8);
        for (int i = 0; i < 8; i++)
            crc = (uint16_t)(crc << 1 ^ (crc & 0x8000 ? 0x1021 : 0));
    }
    return crc;
}
