// ANCHOR: args
long third(long a, long b, long c)
{
    (void)a, (void)b;
    return c;
}

long eighth(long a, long b, long c, long d,
            long e, long f, long g, long h)
{
    (void)a, (void)b, (void)c, (void)d, (void)e, (void)f, (void)g;
    return h;
}

double mixed(long a, double x, long b, double y)
{
    (void)a, (void)x, (void)b;
    return y;
}
// ANCHOR_END: args
