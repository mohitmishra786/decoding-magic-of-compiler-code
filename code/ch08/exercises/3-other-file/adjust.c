/* Exercise 3: halfway() lives in another file. Its body is
 *     return x / 2 + y / 2 + (x & y & 1);
 * The compiler sees only the declaration and calls it for every element. Remove
 * the calls without a linker option. */
unsigned halfway(unsigned x, unsigned y);

void blend(unsigned *restrict a, const unsigned *restrict b, int n)
{
    for (int i = 0; i < n; i++)
        a[i] = halfway(a[i], b[i]);
}
