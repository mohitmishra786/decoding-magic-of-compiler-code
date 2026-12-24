// ANCHOR: pair
unsigned udiv8(unsigned x)
{
    return x / 8;
}

int div8(int x)
{
    return x / 8;
}
// ANCHOR_END: pair

// ANCHOR: range
int div8_known_positive(int x)
{
    if (x < 0)
        __builtin_unreachable();
    return x / 8;
}
// ANCHOR_END: range

// ANCHOR: odd
int odd_by_one(int x)
{
    return x % 2 == 1;
}

int odd_by_zero(int x)
{
    return x % 2 != 0;
}
// ANCHOR_END: odd
