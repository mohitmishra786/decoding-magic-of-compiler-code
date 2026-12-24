#include "check.h"
int mystery(const int *, int);

#ifdef __x86_64__
/* The function from the listing. */
int listing(const int *, int);
__asm__(".text\nlisting:\n"
        "\ttestl %esi, %esi\n\tjle 4f\n\tmovslq %esi, %rsi\n"
        "\tleaq (%rdi,%rsi,4), %rdx\n\txorl %eax, %eax\n"
        "3:\n\tmovl (%rdi), %ecx\n\tcmpl %ecx, %eax\n\tcmovl %ecx, %eax\n"
        "\taddq $4, %rdi\n\tcmpq %rdx, %rdi\n\tjne 3b\n\tret\n"
        "4:\n\txorl %eax, %eax\n\tret\n");
#else
/* The same in C, for other processors. Reading it spoils the exercise. */
static int listing(const int *p, int n)
{
    int r = 0;
    while (n-- > 0) {
        r = r < *p ? *p : r;
        p++;
    }
    return r;
}
#endif

int main(void)
{
    int a[20];
    for (int round = 0; round < 20000; round++) {
        for (int i = 0; i < 20; i++)
            a[i] = (int)random_u32() >> (round % 24);
        for (int n = -1; n <= 20; n++)
            CHECK_SAME(mystery(a, n), listing(a, n), n);
    }
    int negative[] = {-5, -3, -9};
    CHECK_SAME(mystery(negative, 3), listing(negative, 3), 3);
    return 0;
}
