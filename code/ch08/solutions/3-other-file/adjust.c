/* A call into another file hides everything: the result, the stores it may
 * make, and whether it returns. A static inline definition that both files
 * include from a header gives the compiler the body.
 *
 * Common wrong answer: __attribute__((const)). It permits merging of calls with
 * equal arguments, and here every round has other arguments. */
static inline unsigned halfway_inline(unsigned x, unsigned y)
{
    return x / 2 + y / 2 + (x & y & 1);
}

void blend(unsigned *restrict a, const unsigned *restrict b, int n)
{
    for (int i = 0; i < n; i++)
        a[i] = halfway_inline(a[i], b[i]);
}
