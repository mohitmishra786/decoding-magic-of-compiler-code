/* `minus` is 1 or 0. Without a second loop or a call, the sign costs one
 * comparison and one selection for each line. */
long total(const char *p, const char *end)
{
    long sum = 0;
    while (p < end) {
        while (*p++ != ',')
            ;
        while (*p++ != ',')
            ;
        int minus = *p == '-';
        p += minus;
        long cents = 0;
        for (; *p >= '0' && *p <= '9'; p++)
            cents = cents * 10 + (*p - '0');
        sum += minus ? -cents : cents;
        while (*p++ != '\n')
            ;
    }
    return sum;
}
