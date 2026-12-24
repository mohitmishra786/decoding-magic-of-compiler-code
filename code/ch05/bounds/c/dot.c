// ANCHOR: dot
unsigned dot(const unsigned *a, const unsigned *b, int n)
{
    unsigned sum = 0;
    for (int i = 0; i < n; i++)
        sum += a[i] * b[i];
    return sum;
}
// ANCHOR_END: dot
