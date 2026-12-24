/* a[i] and *n have the same type, so a store to a[i] may change *n. The loop
 * then has no number of rounds that is known before it starts, and the
 * compiler needs one to split the work into blocks. A local copy cannot be
 * changed by a store to the array.
 *
 * Common wrong answer: const. It forbids writes through n and says nothing
 * about writes through a. */
void triple(unsigned *a, const unsigned *n)
{
    unsigned rounds = *n;
    for (unsigned i = 0; i < rounds; i++)
        a[i] *= 3;
}
