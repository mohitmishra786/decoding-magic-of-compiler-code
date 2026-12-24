#include "check.h"
typedef uint32_t crc(uint32_t, const uint8_t *, size_t);
crc crc_if, ref_crc_if, crc_bits, crc_rs_c;
uint32_t crc_table(uint32_t, const uint8_t *, size_t, const uint32_t *);

int main(void)
{
    static uint8_t data[300];
    static uint32_t table[256];
    for (int i = 0; i < 256; i++) {
        uint8_t byte = (uint8_t)i;
        table[i] = ref_crc_if(0, &byte, 1);
    }
    /* The check value of CRC-32 for these nine characters. */
    CHECK_SAME(~crc_if(~0u, (const uint8_t *)"123456789", 9), 0xCBF43926, 9);
    for (size_t n = 0; n < 300; n++) {
        uint32_t start = random_u32(), want = ref_crc_if(start, data, n);
        CHECK_SAME(crc_if(start, data, n), want, n);
        CHECK_SAME(crc_bits(start, data, n), want, n);
        CHECK_SAME(crc_rs_c(start, data, n), want, n);
        CHECK_SAME(crc_table(start, data, n, table), want, n);
        data[n] = (uint8_t)random_u32();
    }
    puts("ok");
}
