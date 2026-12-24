// ANCHOR: late
int price(int kind)
{
    int cents;
    if (kind == 1)
        cents = 250;
    else if (kind == 2)
        cents = 400;
    return cents;
}
// ANCHOR_END: late
