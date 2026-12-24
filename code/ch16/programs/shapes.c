/* One checksum in four spellings. -DBITS=16 selects CRC-16, and SHAPE the body. */
#include <stddef.h>
#include <stdint.h>
#if BITS == 32
typedef uint32_t word;
#define IN(c, b) (c ^ b)
#define TEST(c) (c & 1)
#define SHIFT(c) (c >> 1)
#define POLY 0xEDB88320u
#else
typedef uint16_t word;
#define IN(c, b) (c ^ b << 8)
#define TEST(c) (c & 0x8000)
#define SHIFT(c) (c << 1)
#define POLY 0x1021
#endif

word crc(word c, const uint8_t *p, size_t n)
{
    for (size_t k = 0; k < n; k++) {
        c = (word)IN(c, p[k]);
        for (int i = 0; i < 8; i++) {
#if SHAPE == 1
            if (TEST(c)) c = (word)(SHIFT(c) ^ POLY); else c = (word)SHIFT(c);
#elif SHAPE == 2
            c = (word)(TEST(c) ? SHIFT(c) ^ POLY : SHIFT(c));
#elif SHAPE == 3
            c = (word)(SHIFT(c) ^ (TEST(c) ? POLY : 0));
#else
            c = (word)(SHIFT(c) ^ (POLY & -(word)!!TEST(c)));
#endif
        }
    }
    return c;
}
