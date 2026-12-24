// ANCHOR: pair
void set_twice(int *p)
{
    *p = 1;
    *p = 2;
}

void report(void);

void set_around_call(int *p)
{
    *p = 1;
    report();
    *p = 2;
}
// ANCHOR_END: pair
