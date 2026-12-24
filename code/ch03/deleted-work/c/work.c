/* These functions throw a result away on purpose. */
#pragma GCC diagnostic ignored "-Wunused-but-set-variable"

// ANCHOR: pair
void sum_unused(const int *a, int n)
{
    int sum = 0;
    for (int i = 0; i < n; i++)
        sum += a[i];
    (void)sum;
}

int sum_returned(const int *a, int n)
{
    int sum = 0;
    for (int i = 0; i < n; i++)
        sum += a[i];
    return sum;
}
// ANCHOR_END: pair

// ANCHOR: keep
static inline void keep(int value)
{
    __asm__ volatile("" : : "r"(value));
}

void sum_kept(const int *a, int n)
{
    int sum = 0;
    for (int i = 0; i < n; i++)
        sum += a[i];
    keep(sum);
}
// ANCHOR_END: keep

// ANCHOR: volatile
void sum_volatile(const int *a, int n)
{
    volatile int sum = 0;
    for (int i = 0; i < n; i++)
        sum += a[i];
}
// ANCHOR_END: volatile
