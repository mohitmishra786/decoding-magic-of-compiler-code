// ANCHOR: pair
void scale_serial(float *a, float factor, int n)
{
    for (int i = 0; i < n; i++)
        a[i] *= factor;
}

void scale(float *a, float factor, int n)
{
#pragma omp parallel for
    for (int i = 0; i < n; i++)
        a[i] *= factor;
}
// ANCHOR_END: pair
