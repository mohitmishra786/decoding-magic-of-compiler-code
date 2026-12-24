#include "check.h"
int step(int x) { return x * 2; }
void fill(int *a, int n)
{
    for (int i = 0; i < n; i++)
        a[i] = 7 - i;
}
int step_and_keep(int), first_of_four(void);

int main(void)
{
    CHECK_SAME(step_and_keep(5), 15, 5);
    CHECK_SAME(first_of_four(), 7, 0);
    puts("ok");
}
