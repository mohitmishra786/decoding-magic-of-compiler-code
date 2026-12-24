// ANCHOR: add
void add_twice(int *a, int *b, const int *x)
{
    *a += *x;
    *b += *x;
}
// ANCHOR_END: add

// ANCHOR: restrict
void add_twice_restrict(int *restrict a, int *restrict b,
                        const int *restrict x)
{
    *a += *x;
    *b += *x;
}
// ANCHOR_END: restrict

// ANCHOR: local
void add_twice_local(int *a, int *b, const int *x)
{
    int amount = *x;
    *a += amount;
    *b += amount;
}
// ANCHOR_END: local
