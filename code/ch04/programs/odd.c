#include <stdio.h>

// ANCHOR: odd
int is_odd(int x)
{
    return x % 2 == 1;
}
// ANCHOR_END: odd

int main(void)
{
    printf("is_odd(3) = %d, is_odd(-3) = %d\n", is_odd(3), is_odd(-3));
    printf("-3 %% 2 = %d\n", -3 % 2);
}
