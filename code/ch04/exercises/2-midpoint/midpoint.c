/* Exercise 2: this midpoint is correct, but its division carries a
 * correction for negative numbers. Callers promise 0 <= lo <= hi.
 * Change the source so that the correction disappears from the assembly. */
int midpoint(int lo, int hi)
{
    return lo + (hi - lo) / 2;
}
