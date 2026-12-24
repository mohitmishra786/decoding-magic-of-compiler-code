#include <stdio.h>

int score(int x)
{
    if (x % 1000 == 999)
        return x / 7 + x % 11;
    return x + 1;
}

int main(void)
{
    unsigned sum = 0;
    for (int i = 0; i < 1000000; i++)
        sum += (unsigned)score(i);
    printf("%u\n", sum);
}
