// ANCHOR: pair
void sum_into_int(int *total, const int *a, int n)
{
    for (int i = 0; i < n; i++)
        *total += a[i] > 0;
}

void sum_into_float(float *total, const int *a, int n)
{
    for (int i = 0; i < n; i++)
        *total += a[i] > 0;
}
// ANCHOR_END: pair

// ANCHOR: types
int same_type(int *a, int *b)
{
    *a = 1;
    *b = 2;
    return *a;
}

int other_type(int *a, float *b)
{
    *a = 1;
    *b = 2;
    return *a;
}

int bytes(int *a, unsigned char *b)
{
    *a = 1;
    *b = 2;
    return *a;
}
// ANCHOR_END: types
