#include <stddef.h>
#include <stdint.h>

// ANCHOR: if
uint32_t crc_if(uint32_t crc, const uint8_t *p, size_t n)
{
    for (size_t k = 0; k < n; k++) {
        crc ^= p[k];
        for (int i = 0; i < 8; i++) {
            if (crc & 1)
                crc = crc >> 1 ^ 0xEDB88320;
            else
                crc = crc >> 1;
        }
    }
    return crc;
}
// ANCHOR_END: if

/* What GCC and Clang should find by themselves. */
// ANCHOR: table
uint32_t crc_table(uint32_t crc, const uint8_t *p, size_t n,
                   const uint32_t table[256])
{
    for (size_t k = 0; k < n; k++)
        crc = crc >> 8 ^ table[(crc ^ p[k]) & 255];
    return crc;
}
// ANCHOR_END: table

/* The loop as it stands. The empty asm hides the value from the optimiser. */
uint32_t crc_bits(uint32_t crc, const uint8_t *p, size_t n)
{
    for (size_t k = 0; k < n; k++) {
        crc ^= p[k];
        for (int i = 0; i < 8; i++) {
            __asm__("" : "+r"(crc));
            crc = crc >> 1 ^ (0xEDB88320 & -(crc & 1));
        }
    }
    return crc;
}
