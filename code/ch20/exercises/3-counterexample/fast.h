/* Read a number, eight digits at a time. It passes a test with a million
 * random numbers of type uint32_t, and it is wrong. */
#include <stdint.h>
#include <string.h>

static uint64_t fast(const char *p)
{
    size_t size = strlen(p);
    uint64_t value = 0;
    for (; size >= 8; p += 8, size -= 8) {
        uint64_t w;
        memcpy(&w, p, 8);
        w = (w & 0x0F0F0F0F0F0F0F0F) * 2561 >> 8;
        w = (w & 0x00FF00FF00FF00FF) * 6553601 >> 16;
        w = (w & 0x0000FFFF0000FFFF) * 42949672960001 >> 32;
        value = value * 10000000 + w;
    }
    for (; size; p++, size--)
        value = value * 10 + (uint64_t)(*p - '0');
    return value;
}
