/* Exercise 3: total() returns -1 when an amount is negative. The return in the
 * middle keeps Clang 23.1.8 from using vector instructions. Move the check so that
 * both compilers use them. The result must stay the same. */
int total(const int *a, int n)
{
    unsigned sum = 0;
    for (int i = 0; i < n; i++) {
        if (a[i] < 0)
            return -1;
        sum += (unsigned)a[i];
    }
    return (int)(sum & 0x7FFFFFFF);
}
