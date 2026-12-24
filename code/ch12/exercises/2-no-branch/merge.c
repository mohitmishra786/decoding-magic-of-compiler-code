/* Exercise 2: merge() takes the smaller head of two sorted lists in each step.
 * With random data the branch is wrong half of the time. Write the loop so that
 * no branch depends on the data, and look for cmov or csel in the assembly. */
void merge(int *restrict out, const int *a, int na, const int *b, int nb)
{
    int i = 0, j = 0;
    while (i < na && j < nb) {
        if (b[j] < a[i])
            *out++ = b[j++];
        else
            *out++ = a[i++];
    }
    while (i < na)
        *out++ = a[i++];
    while (j < nb)
        *out++ = b[j++];
}
