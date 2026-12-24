// ANCHOR: pair
unsigned sum_racy(const unsigned *a, int n)
{
    unsigned sum = 0;
#pragma omp parallel for
    for (int i = 0; i < n; i++)
        sum += a[i];
    return sum;
}

unsigned sum_reduced(const unsigned *a, int n)
{
    unsigned sum = 0;
#pragma omp parallel for reduction(+:sum)
    for (int i = 0; i < n; i++)
        sum += a[i];
    return sum;
}
// ANCHOR_END: pair

// ANCHOR: atomic
unsigned sum_atomic(const unsigned *a, int n)
{
    unsigned sum = 0;
#pragma omp parallel for
    for (int i = 0; i < n; i++)
#pragma omp atomic
        sum += a[i];
    return sum;
}
// ANCHOR_END: atomic
