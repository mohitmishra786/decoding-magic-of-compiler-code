/* Four ways to find the first element that is not smaller than x in a sorted
 * array. All return its index, or n when there is none. */

// ANCHOR: linear
int linear_exit(const int *a, int n, int x)
{
    for (int i = 0; i < n; i++)
        if (a[i] >= x)
            return i;
    return n;
}

int linear_count(const int *a, int n, int x)
{
    int smaller = 0;
    for (int i = 0; i < n; i++)
        smaller += a[i] < x;
    return smaller;
}
// ANCHOR_END: linear

// ANCHOR: binary
int binary_branch(const int *a, int n, int x)
{
    int low = 0, high = n;
    while (low < high) {
        int middle = low + (high - low) / 2;
        if (a[middle] < x)
            low = middle + 1;
        else
            high = middle;
    }
    return low;
}
// ANCHOR_END: binary

// ANCHOR: steps
int binary_steps(const int *a, int n, int x)
{
    const int *base = a;
    if (n <= 0)
        return 0;
    while (n > 1) {
        int half = n / 2;
        base += (base[half - 1] < x) * half;
        n -= half;
    }
    return (int)(base - a) + (*base < x);
}
// ANCHOR_END: steps
