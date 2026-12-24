/* Exercise 1: a refund has a minus sign, as in "100017,4711,-1995,2". This
 * version counts it as 0. Make it subtract refunds, and keep one pass over the
 * text without a call. */
long total(const char *p, const char *end)
{
    long sum = 0;
    while (p < end) {
        while (*p++ != ',')
            ;
        while (*p++ != ',')
            ;
        long cents = 0;
        for (; *p >= '0' && *p <= '9'; p++)
            cents = cents * 10 + (*p - '0');
        sum += cents;
        while (*p++ != '\n')
            ;
    }
    return sum;
}
