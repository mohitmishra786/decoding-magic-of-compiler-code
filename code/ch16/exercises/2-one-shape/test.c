#include <stddef.h>
#include <stdint.h>
#include <stdio.h>
uint16_t crc_ccitt(uint16_t, const uint8_t *, size_t);

int main(void)
{
    /* The check value of CRC-16/XMODEM, and the one that starts with FFFF. */
    unsigned a = crc_ccitt(0, (const uint8_t *)"123456789", 9);
    unsigned b = crc_ccitt(0xFFFF, (const uint8_t *)"123456789", 9);
    if (a != 0x31C3 || b != 0x29B1) {
        printf("got %04X and %04X, expected 31C3 and 29B1\n", a, b);
        return 1;
    }
    return 0;
}
