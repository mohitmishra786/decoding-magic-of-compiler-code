#include <stdio.h>

// ANCHOR: main
unsigned brighter(unsigned x);

__attribute__((noinline))
void adjust(unsigned *a, int n)
{
    for (int i = 0; i < n; i++)
        a[i] = brighter(a[i]);
}
// ANCHOR_END: main

int main(void)
{
    unsigned a[100];
    for (unsigned i = 0; i < 100; i++)
        a[i] = i;
    adjust(a, 100);
    printf("%u\n", a[99]);
}
