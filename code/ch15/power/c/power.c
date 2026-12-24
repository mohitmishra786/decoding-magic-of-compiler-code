#ifdef __clang__
#define APART __attribute__((noinline))
#else
#define APART __attribute__((noipa))
#endif

// ANCHOR: power
static int power(int base, int exponent)
{
    int result = 1;
    for (int i = 0; i < exponent; i++)
        result *= base;
    return result;
}

int cube(int x)
{
    return power(x, 3);
}
// ANCHOR_END: power

/* The same loop, and a caller that may not look into it. */
APART int power_apart(int base, int exponent)
{
    return power(base, exponent);
}

int cube_apart(int x)
{
    return power_apart(x, 3);
}
