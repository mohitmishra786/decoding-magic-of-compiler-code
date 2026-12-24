/* Exercise 1: several threads count how often each value from 0 to 3 occurs.
 * They lose counts. Repair the function and keep the loop parallel. */
void histogram(const unsigned char *a, int n, long count[4])
{
    for (int k = 0; k < 4; k++)
        count[k] = 0;
#pragma omp parallel for
    for (int i = 0; i < n; i++)
        count[a[i]]++;
}
