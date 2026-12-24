/* This program goes into a chip with little memory. Its code must be smaller than
 * at -O2. */
void fill(short *a, int n)
{
    for (int i = 0; i < n; i++)
        a[i] = (short)(a[i] * 3 + i);
}

int largest(const short *a, int n)
{
    int best = a[0];
    for (int i = 1; i < n; i++)
        if (a[i] > best)
            best = a[i];
    return best;
}

int main(void)
{
    static short a[64];
    fill(a, 64);
    fill(a, 64);
    return largest(a, 64) != 252;
}
