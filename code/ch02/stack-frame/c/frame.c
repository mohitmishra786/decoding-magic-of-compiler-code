// ANCHOR: keep
int step(int x);

int step_and_keep(int x)
{
    return step(x) + x;
}
// ANCHOR_END: keep

// ANCHOR: array
void fill(int *a, int n);

int first_of_four(void)
{
    int a[4];
    fill(a, 4);
    return a[0];
}
// ANCHOR_END: array
