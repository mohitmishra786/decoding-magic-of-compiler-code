/* A caller that breaks the promise of restrict. */
#include <stdio.h>

// ANCHOR: promise
__attribute__((noinline))
void shift_up(int *restrict to, const int *restrict from, int n)
{
    for (int i = 0; i < n; i++)
        to[i] = from[i];
}

int main(void)
{
    int a[12] = {0, 1, 2, 3, 4, 5, 6, 7, 8, 9, 10, 11};
    shift_up(a + 1, a, 11);
    for (int i = 0; i < 12; i++)
        printf("%d ", a[i]);
    printf("\n");
}
// ANCHOR_END: promise
