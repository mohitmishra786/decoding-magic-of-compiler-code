#include <stdio.h>
#include <stdlib.h>
#include <string.h>

/* Every function adds up the third column of lines such as
 * "100017,4711,1995,2\n". */

// ANCHOR: sscanf
long total_sscanf(const char *text)
{
    long total = 0, cents;
    while (sscanf(text, "%*d,%*d,%ld", &cents) == 1) {
        total += cents;
        text = strchr(text, '\n') + 1;
    }
    return total;
}
// ANCHOR_END: sscanf

// ANCHOR: strtol
long total_strtol(const char *p, const char *end)
{
    long total = 0;
    while (p < end) {
        p = strchr(p, ',') + 1;
        p = strchr(p, ',') + 1;
        total += strtol(p, NULL, 10);
        p = strchr(p, '\n') + 1;
    }
    return total;
}
// ANCHOR_END: strtol

// ANCHOR: digits
long total_digits(const char *p, const char *end)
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
// ANCHOR_END: digits

// ANCHOR: memchr
static inline const char *behind(const char *p, char c, const char *end)
{
    return (const char *)memchr(p, c, (size_t)(end - p)) + 1;
}
// ANCHOR_END: memchr

long total_memchr(const char *p, const char *end)
{
    long total = 0;
    while (p < end) {
        p = behind(behind(p, ',', end), ',', end);
        long cents = 0;
        for (; *p >= '0' && *p <= '9'; p++)
            cents = cents * 10 + (*p - '0');
        total += cents;
        p = behind(p, '\n', end);
    }
    return total;
}
