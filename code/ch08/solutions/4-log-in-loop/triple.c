/* log_value() is in another file and might change `verbose`, so the compiler
 * has to load and test it in every round. Our program does not do that. One test
 * in front of the loops leaves a loop without calls for the quiet case.
 *
 * Common wrong answer: a local copy of verbose. Both compilers can then split
 * the loop themselves, and whether they do depends on the version. */
extern int verbose;
void log_value(int index, unsigned value);

void triple(unsigned *a, int n)
{
    if (verbose)
        for (int i = 0; i < n; i++)
            log_value(i, a[i]);
    for (int i = 0; i < n; i++)
        a[i] *= 3;
}
