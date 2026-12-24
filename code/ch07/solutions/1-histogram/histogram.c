/* count[k]++ is a load, an addition and a store. When two threads load the
 * same value, one of the two additions is lost. The reduction gives each thread
 * its own four counters, sets them to zero and adds them up at the end.
 *
 * Common wrong answer: omp atomic. The results are right, and every increment
 * then fights for the same cache line. */
void histogram(const unsigned char *a, int n, long count[4])
{
    for (int k = 0; k < 4; k++)
        count[k] = 0;
#pragma omp parallel for reduction(+:count[:4])
    for (int i = 0; i < n; i++)
        count[a[i]]++;
}
