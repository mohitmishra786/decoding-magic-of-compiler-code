/* Exercise 4: with `verbose` set, the function logs each value before it
 * changes it. The check in the loop keeps the loop scalar even when nothing is
 * logged. Change the function so that GCC and Clang vectorise the quiet case.
 * The log must stay the same. */
extern int verbose;
void log_value(int index, unsigned value);

void triple(unsigned *a, int n)
{
    for (int i = 0; i < n; i++) {
        if (verbose)
            log_value(i, a[i]);
        a[i] *= 3;
    }
}
