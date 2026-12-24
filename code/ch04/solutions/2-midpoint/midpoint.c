/* hi - lo is not negative, but the compiler sees only two ints and has to
 * round a negative difference towards zero. An unsigned difference cannot be
 * negative, so the division becomes one shift.
 *
 * Common wrong answer: (lo + hi) / 2. It keeps the correction and overflows
 * when the sum passes INT_MAX. */
int midpoint(int lo, int hi)
{
    return lo + (int)((unsigned)(hi - lo) / 2);
}
