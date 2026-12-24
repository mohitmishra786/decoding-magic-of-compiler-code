#include "../../words/c/words.h"

// ANCHOR: careful
/* Read one line byte by byte. Return the next line, or NULL for a line
 * without a number in the third column. */
static const char *careful(const char *p, const char *end, long *total)
{
    for (int commas = 0; commas < 2; p++) {
        if (p == end || *p == '\n')
            return NULL;
        commas += *p == ',';
    }
    int minus = p < end && *p == '-';
    const char *first = p += minus;
    long cents = 0;
    while (p < end && p - first < 15 && *p >= '0' && *p <= '9')
        cents = cents * 10 + (*p++ - '0');
    if (p == first || p == end || *p != ',')
        return NULL;
    while (p < end && *p != '\n')
        p++;
    *total += minus ? -cents : cents;
    return p < end ? p + 1 : end;
}
// ANCHOR_END: careful

// ANCHOR: common
/* The usual line: four fields, and one to seven digits in the third.
 * Return NULL for any other. */
static inline const char *usual(const char *p, long *total)
{
    if ((p = skip(p))[-1] != ',' || (p = skip(p))[-1] != ',')
        return NULL;
    uint64_t w = load8(p), stops = ~w & EACH(0x10);
    int bits = stops ? __builtin_ctzll(stops) & ~7 : 0;
    uint64_t digits = (w ^ EACH('0')) << 1 << (63 - bits);
    uint64_t wrong = (digits | (digits + EACH(0x76))) & EACH(0x80);
    if (!bits || wrong || p[bits / 8] != ',')
        return NULL;
    p = skip(p + bits / 8 + 1);
    if (p[-1] != '\n')
        return NULL;
    *total += (long)eight(digits);
    return p;
}
// ANCHOR_END: common

// ANCHOR: checked
/* Return 1 and the total, or 0 if a line has no number in its place. */
int total_checked(const char *p, const char *end, long *total)
{
    const char *rest = safe(p, end);
    *total = 0;
    while (p && p < end) {
        const char *next = p < rest ? usual(p, total) : NULL;
        p = next ? next : careful(p, end, total);
    }
    return p != NULL;
}
// ANCHOR_END: checked
