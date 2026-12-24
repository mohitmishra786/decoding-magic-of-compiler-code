/* Make the table that chapter 20 reads: "order,customer,cents,quantity\n".
 * With `even`, all numbers in a column have the same length. */
#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>

static uint32_t lines_random(void)
{
    static uint64_t s = 0x9E3779B97F4A7C15u;
    s ^= s >> 12;
    s ^= s << 25;
    s ^= s >> 27;
    return (uint32_t)((s * 0x2545F4914F6CDD1Du) >> 32);
}

/* A number with 1 to `most` digits, or with `most` digits if `even`. */
static int lines_number(int most, int even)
{
    int low = 1;
    for (int n = even ? most : 1 + (int)(lines_random() % (unsigned)most); n > 1; n--)
        low *= 10;
    return low + (int)(lines_random() % (unsigned)(9 * low));
}

static char *lines_make(int lines, int even, size_t *size)
{
    char *text = malloc((size_t)lines * 40 + 1), *p = text;
    if (!text)
        exit(1);
    *p = 0;
    for (int i = 0; i < lines; i++)
        p += sprintf(p, "%d,%d,%d,%d\n", 100000 + i, lines_number(4, even), lines_number(6, even), lines_number(2, even));
    *size = (size_t)(p - text);
    return text;
}
