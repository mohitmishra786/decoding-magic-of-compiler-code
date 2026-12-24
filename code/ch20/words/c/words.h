/* Eight characters at a time. */
#include <stdint.h>
#include <string.h>

// ANCHOR: skip
#define EACH(byte) (0x0101010101010101u * (byte))

static inline uint64_t load8(const char *p)
{
    uint64_t w;
    memcpy(&w, p, 8);
    return w;
}

/* The place behind the next comma or line end. */
static inline const char *skip(const char *p)
{
    uint64_t stops;
    while (!(stops = ~load8(p) & EACH(0x10)))
        p += 8;
    return p + __builtin_ctzll(stops) / 8 + 1;
}
// ANCHOR_END: skip

// ANCHOR: eight
/* Eight digits as a number. The last digit is in the highest byte. */
static inline uint64_t eight(uint64_t w)
{
    w = (w & EACH(0x0F)) * 2561 >> 8;
    w = (w & 0x00FF00FF00FF00FF) * 6553601 >> 16;
    return (w & 0x0000FFFF0000FFFF) * 42949672960001 >> 32;
}
// ANCHOR_END: eight

// ANCHOR: safe
/* The start of a line, eight bytes or more in front of `end`. */
static inline const char *safe(const char *text, const char *end)
{
    const char *p = end - text >= 8 ? end - 8 : text;
    while (p > text && p[-1] != '\n')
        p--;
    return p;
}
// ANCHOR_END: safe
