// ANCHOR: pair
int sum_int(const int *a, int n)
{
    int sum = 0;
    for (int i = 0; i < n; i++)
        sum += a[i];
    return sum;
}

float sum_float(const float *a, int n)
{
    float sum = 0;
    for (int i = 0; i < n; i++)
        sum += a[i];
    return sum;
}
// ANCHOR_END: pair

// ANCHOR: allowed
float sum_reordered(const float *a, int n)
{
    float sum = 0;
#pragma omp simd reduction(+:sum)
    for (int i = 0; i < n; i++)
        sum += a[i];
    return sum;
}
// ANCHOR_END: allowed
