/* Exercise 2: stamp() writes a date and a time, and put() is copied into it six
 * times. Make the code of this file at least a third smaller at -O2, with GCC and
 * with Clang, and with the same results. Do not change the flags. */
__attribute__((always_inline))
static inline char *put(char *to, unsigned n, int width)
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
