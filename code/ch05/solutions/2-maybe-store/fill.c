/* The compiler may not invent a store. Another thread could write a[i] at the
 * same moment, and a store of the old value would undo that write. The baseline
 * targets have no vector store that skips lanes. This version always stores,
 * either the new or the old value, so the source itself permits it.
 *
 * The old value is read before the choice, in every round. With `value : a[i]`
 * in one line the load belongs to one side of the choice. GCC 16.2 vectorises
 * that form too, but Clang 23.1 keeps a branch around the load and stays scalar.
 *
 * Common wrong answer: restrict alone. It says that the arrays do not overlap,
 * and the block here is the condition around the store. */
void fill_masked(unsigned *restrict a, const unsigned *restrict mask,
                 unsigned value, int n)
{
    for (int i = 0; i < n; i++) {
        unsigned old = a[i];
        a[i] = mask[i] != 0 ? value : old;
    }
}
