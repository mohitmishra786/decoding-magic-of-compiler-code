/* The timed loops, in their own file so that the caller cannot see the
 * divisor. Two kinds: independent divisions, and a chain in which each
 * division waits for the one before. */

// ANCHOR: independent
unsigned sum_div13(const int *x, int n)
{
    unsigned sum = 0;
    for (int i = 0; i < n; i++)
        sum += (unsigned)(x[i] / 13);
    return sum;
}

unsigned sum_div_any(const int *x, int n, int d)
{
    unsigned sum = 0;
    for (int i = 0; i < n; i++)
        sum += (unsigned)(x[i] / d);
    return sum;
}
// ANCHOR_END: independent

// ANCHOR: chain
int chain_div13(int x, int n)
{
    for (int i = 0; i < n; i++)
        x = 2147483647 - x / 13;
    return x;
}

int chain_div_any(int x, int n, int d)
{
    for (int i = 0; i < n; i++)
        x = 2147483647 - x / d;
    return x;
}
// ANCHOR_END: chain
