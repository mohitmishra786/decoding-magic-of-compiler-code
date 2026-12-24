// ANCHOR: pick
int larger(int a, int b)
{
    return a > b ? a : b;
}

int either(int first, const int *p, const int *q)
{
    return first ? *p : *q;
}

int value_or(const int *p, int other)
{
    return p ? *p : other;
}
// ANCHOR_END: pick
