#include <stdio.h>

// ANCHOR: dangling
int *new_counter(void)
{
    int counter = 1;
    int *p = &counter;
    return p;
}

int main(void)
{
    int *c = new_counter();
    printf("%d\n", *c);
}
// ANCHOR_END: dangling
