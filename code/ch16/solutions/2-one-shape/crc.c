/* An if with both branches written out is the only one of the usual spellings that
 * both compilers recognise. They compare the loop with the shape that they know, and
 * not with every formula that has the same result.
 *
 * Common wrong answer: crc << 1 ^ (0x1021 & -(crc >> 15)), because it has no jump. It is
 * right, and neither compiler recognises it, so it takes eight steps for each byte.
 *
 * The recognition may change with the next version. Where the speed matters, write
 * the table yourself, or keep a test such as check.sh. */
#include <stddef.h>
#include <stdint.h>

uint16_t crc_ccitt(uint16_t crc, const uint8_t *p, size_t n)
{
    for (size_t k = 0; k < n; k++) {
        crc = (uint16_t)(crc ^ p[k] << 8);
        for (int i = 0; i < 8; i++) {
            if (crc & 0x8000)
                crc = (uint16_t)(crc << 1 ^ 0x1021);
            else
                crc = (uint16_t)(crc << 1);
        }
    }
    return crc;
}
