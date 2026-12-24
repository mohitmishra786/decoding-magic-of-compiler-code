/* The loop always runs to the end, so the compiler knows how often it runs before it
 * starts. The sign bit of any is set as soon as one amount was negative.
 *
 * It does more work when a negative amount comes early. That is a good trade only if
 * negative amounts are rare.
 *
 * Common wrong answer: testing sum < 0 at the end. Positive amounts can hide a
 * negative one. */
int total(const int *a, int n)
{
    unsigned sum = 0;
    int any = 0;
    for (int i = 0; i < n; i++) {
        any |= a[i];
        sum += (unsigned)a[i];
    }
    return any < 0 ? -1 : (int)(sum & 0x7FFFFFFF);
}
