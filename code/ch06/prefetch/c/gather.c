// ANCHOR: pair
unsigned sum_picked(const unsigned *a, const unsigned *pick, int n)
{
    unsigned sum = 0;
    for (int i = 0; i < n; i++)
        sum += a[pick[i]];
    return sum;
}

enum { AHEAD = 32 };

unsigned sum_prefetched(const unsigned *a, const unsigned *pick, int n)
{
    unsigned sum = 0;
    for (int i = 0; i < n; i++) {
        if (i + AHEAD < n)
            __builtin_prefetch(&a[pick[i + AHEAD]]);
        sum += a[pick[i]];
    }
    return sum;
}
// ANCHOR_END: pair

// ANCHOR: chain
unsigned follow(const unsigned *next, unsigned at, int steps)
{
    for (int i = 0; i < steps; i++)
        at = next[at];
    return at;
}
// ANCHOR_END: chain
