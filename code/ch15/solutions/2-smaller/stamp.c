/* One body of put is enough. noinline keeps it apart, and six calls take much less
 * room than six loops.
 *
 * Common wrong answer: delete always_inline and measure once. The compiler then
 * decides by its own estimate, which changes with the version and with every edit
 * of put. Write noinline where the size matters.
 *
 * The other way is a build with -Os. It changes the whole file, and here the flags
 * were fixed. */
__attribute__((noinline))
static char *put(char *to, unsigned n, int width)
{
    char digits[10];
    int k = 0;
    do {
        digits[k++] = (char)('0' + n % 10);
        n /= 10;
    } while (n);
    while (width-- > k)
        *to++ = '0';
    while (k)
        *to++ = digits[--k];
    return to;
}

void stamp(char *to, const unsigned t[6])
{
    to = put(to, t[0], 4);
    *to++ = '-';
    to = put(to, t[1], 2);
    *to++ = '-';
    to = put(to, t[2], 2);
    *to++ = ' ';
    to = put(to, t[3], 2);
    *to++ = ':';
    to = put(to, t[4], 2);
    *to++ = ':';
    to = put(to, t[5], 2);
    *to = 0;
}
