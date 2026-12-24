/* *found and a[i] are both int, so the type rules do not separate them, and
 * every store to *found may change an element that comes later. A local variable
 * whose address nobody takes cannot be an element of a[]. It stays in a
 * register, and the loop becomes a reduction.
 *
 * Common wrong answer: const int *a. It forbids writes through a, and *found is
 * written through another pointer. */
void count_equal(int *found, const int *a, int n, int value)
{
    int count = 0;
    for (int i = 0; i < n; i++)
        count += a[i] == value;
    *found = count;
}
