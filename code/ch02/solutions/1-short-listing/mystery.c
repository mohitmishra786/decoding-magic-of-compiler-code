/* The function returns the absolute value. neg computes 0 - x. If that is
 * negative, x was positive, and cmovs puts x back. On Arm64 cneg does both
 * steps at once.
 *
 * Common wrong answer: -x, from reading only the first two lines. */
int mystery(int x)
{
    return x < 0 ? -x : x;
}
