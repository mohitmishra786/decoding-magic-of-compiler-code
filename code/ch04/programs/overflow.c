#include <stdio.h>
#include <stdlib.h>

// ANCHOR: overflow
int twice_half(int x)
{
    return x * 2 / 2;
}

int main(int argc, char **argv)
{
    int x = argc > 1 ? atoi(argv[1]) : 0;
    printf("twice_half(%d) = %d\n", x, twice_half(x));
}
// ANCHOR_END: overflow
