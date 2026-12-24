// ANCHOR: pair
void add_arrays(float *c, const float *a, const float *b, int n)
{
    for (int i = 0; i < n; i++)
        c[i] = a[i] + b[i];
}

void add_apart(float *restrict c, const float *restrict a,
               const float *restrict b, int n)
{
    for (int i = 0; i < n; i++)
        c[i] = a[i] + b[i];
}
// ANCHOR_END: pair

// ANCHOR: known
void add_1024(float *restrict c, const float *restrict a,
              const float *restrict b)
{
    for (int i = 0; i < 1024; i++)
        c[i] = a[i] + b[i];
}
// ANCHOR_END: known
