// ANCHOR: loops
void add_to(int *restrict a, const int *restrict b, int n)
{
    for (int i = 0; i < n; i++)
        a[i] += b[i];
}

void add_1024(int *restrict a, const int *restrict b)
{
    for (int i = 0; i < 1024; i++)
        a[i] += b[i];
}
// ANCHOR_END: loops

// ANCHOR: flag
void by_flag(int *restrict a, const int *restrict b, int n,
             int subtract)
{
    for (int i = 0; i < n; i++) {
        if (subtract)
            a[i] -= b[i];
        else
            a[i] += b[i];
    }
}
// ANCHOR_END: flag
