#include <stdio.h>

static inline int add_one(int x)
{
    int result;
    // ANCHOR: fixed
    __asm__("mov %1, %%ecx\n\t"
            "add $1, %%ecx\n\t"
            "mov %%ecx, %0"
            : "=r"(result)
            : "r"(x)
            : "ecx", "cc");  /* changed here */
    // ANCHOR_END: fixed
    return result;
}

__attribute__((noinline))
int add_one_to_first(int a, int b, int c, int d)
{
    return add_one(a) + b + c + d;
}

int main(void)
{
    printf("%d\n", add_one_to_first(1, 10, 100, 1000));
}
