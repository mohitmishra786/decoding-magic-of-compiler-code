// ANCHOR: pair
static unsigned brighter_here(unsigned x)
{
    return x + x / 4;
}

unsigned brighter_there(unsigned x);  /* the same, in another file */

void adjust_here(unsigned *a, int n)
{
    for (int i = 0; i < n; i++)
        a[i] = brighter_here(a[i]);
}

void adjust_there(unsigned *a, int n)
{
    for (int i = 0; i < n; i++)
        a[i] = brighter_there(a[i]);
}
// ANCHOR_END: pair

// ANCHOR: promise
__attribute__((const)) unsigned weight(unsigned key);
unsigned weight_unknown(unsigned key);

unsigned weigh(const unsigned *a, int n, unsigned key)
{
    unsigned sum = 0;
    for (int i = 0; i < n; i++)
        sum += a[i] * weight(key);
    return sum;
}

unsigned weigh_unknown(const unsigned *a, int n, unsigned key)
{
    unsigned sum = 0;
    for (int i = 0; i < n; i++)
        sum += a[i] * weight_unknown(key);
    return sum;
}
// ANCHOR_END: promise
