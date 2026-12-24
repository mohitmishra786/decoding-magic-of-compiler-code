#include <stdio.h>

// ANCHOR: clobber
static inline int add_one(int x)
{
    int result;
    __asm__("mov %1, %%ecx\n\t"
            "add $1, %%ecx\n\t"
            "mov %%ecx, %0"
            : "=r"(result)  /* output */
            : "r"(x));      /* input. ecx is not mentioned */
    return result;
}

__attribute__((noinline))
int add_one_to_first(int a, int b, int c, int d)
{
    return add_one(a) + b + c + d;
}
// ANCHOR_END: clobber

int main(void)
{
    printf("%d\n", add_one_to_first(1, 10, 100, 1000));
}
