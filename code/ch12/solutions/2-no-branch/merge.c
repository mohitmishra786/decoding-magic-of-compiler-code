/* Both heads are loaded, the smaller one is selected, and the comparison itself
 * moves the indexes on. The remaining branch asks whether a list is empty, which
 * is almost always answered the same way.
 *
 * Common wrong answer: b[j] <= a[i]. For plain numbers the result is the same.
 * For records with equal keys it swaps the two lists, so the merge is no longer
 * stable. */
void merge(int *restrict out, const int *a, int na, const int *b, int nb)
{
    int i = 0, j = 0;
    while (i < na && j < nb) {
        int x = a[i], y = b[j];
        int second = y < x;
        *out++ = second ? y : x;
        j += second;
        i += !second;
    }
    while (i < na)
        *out++ = a[i++];
    while (j < nb)
        *out++ = b[j++];
}
