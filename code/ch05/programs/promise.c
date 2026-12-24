/* The pragma promises that no round depends on another. Here that is false. */
#include <stdio.h>

// ANCHOR: visible
__attribute__((noinline))
void running_sum(int *a, int n)
{
#pragma omp simd
    for (int i = 1; i < n; i++)
        a[i] += a[i - 1];
}
// ANCHOR_END: visible

// ANCHOR: hidden
__attribute__((noinline))
void add_to(int *to, const int *from, int n)
{
#pragma omp simd
    for (int i = 0; i < n; i++)
        to[i] += from[i];
}
// ANCHOR_END: hidden

static void print(const char *name, const int *a)
{
    printf("%-12s", name);
    for (int i = 0; i < 16; i++)
        printf(" %d", a[i]);
    printf("\n");
}

int main(void)
{
    int a[16], b[16];
    for (int i = 0; i < 16; i++)
        a[i] = b[i] = 1;
    running_sum(a, 16);
    print("running_sum", a);
    add_to(b + 1, b, 15);
    print("add_to", b);
}
