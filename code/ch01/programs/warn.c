// ANCHOR: warn
#include <stdio.h>

int first_digit(int x)
{
    while (x >= 10)
        x /= 10;
}

int main(void)
{
    int table[4] = {1, 2, 3, 4};
    printf("%s\n", first_digit(473));
    return table[4];
}
// ANCHOR_END: warn
