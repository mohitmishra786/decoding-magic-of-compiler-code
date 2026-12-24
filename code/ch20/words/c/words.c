#include "words.h"

/* The loop of total_digits, for the last line. */
static long slow(const char *p, const char *end)
{
    long total = 0;
    while (p < end) {
        while (*p++ != ',')
            ;
        while (*p++ != ',')
            ;
        long cents = 0;
        for (; *p >= '0' && *p <= '9'; p++)
            cents = cents * 10 + (*p - '0');
        total += cents;
        while (*p++ != '\n')
            ;
    }
    return total;
}

// ANCHOR: line
/* Add the third number of one line, and return the next line. */
static inline const char *line(const char *p, long *total)
{
    p = skip(skip(p));
    uint64_t w = load8(p), stops = ~w & EACH(0x10);
    if (stops) {
        int bits = __builtin_ctzll(stops) & ~7; /* 8 for each digit */
        *total += (long)eight(w << 1 << (63 - bits));
        p += bits / 8;
    } else { /* eight digits or more */
        long cents = 0;
        for (; *p >= '0' && *p <= '9'; p++)
            cents = cents * 10 + (*p - '0');
        *total += cents;
    }
    return skip(p + 1);
}
// ANCHOR_END: line

static long words(const char *p, const char *end)
{
    long total = 0;
    while (p < end)
        p = line(p, &total);
    return total;
}

// ANCHOR: total
long total_words(const char *text, const char *end)
{
    const char *rest = safe(text, end);
    return words(text, rest) + slow(rest, end);
}
// ANCHOR_END: total

// ANCHOR: halves
long total_halves(const char *text, const char *end)
{
    const char *rest = safe(text, end);
    const char *middle = safe(text, text + (rest - text) / 2);
    const char *p = text, *q = middle;
    long total = 0;
    while (p < middle && q < rest) {
        p = line(p, &total);
        q = line(q, &total);
    }
    return total + words(p, middle) + words(q, rest)
           + slow(rest, end);
}
// ANCHOR_END: halves
