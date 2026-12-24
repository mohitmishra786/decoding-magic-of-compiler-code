// ANCHOR: pair
void add_1_back(unsigned *a, int n)
{
    for (int i = 1; i < n; i++)
        a[i] += a[i - 1];
}

void add_8_back(unsigned *a, int n)
{
    for (int i = 8; i < n; i++)
        a[i] += a[i - 8];
}
// ANCHOR_END: pair

// ANCHOR: forward
void add_next(unsigned *a, int n)
{
    for (int i = 0; i < n - 1; i++)
        a[i] += a[i + 1];
}
// ANCHOR_END: forward
