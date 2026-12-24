// ANCHOR: pair
int step(int x);

int call_last(int x)
{
    return step(x + 1);
}

int call_then_add(int x)
{
    return step(x + 1) + 1;
}
// ANCHOR_END: pair
