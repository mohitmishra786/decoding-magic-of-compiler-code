#include "check.h"
int mystery(int);

/* The function from the listing. */
int listing(int);
#ifdef __x86_64__
__asm__(".text\nlisting:\n\tmovl %edi, %eax\n\tnegl %eax\n\tcmovs %edi, %eax\n\tret\n");
#else
__asm__(".text\nlisting:\n\tcmp w0, 0\n\tcneg w0, w0, lt\n\tret\n");
#endif

int main(void)
{
    for (int i = 0; i < CHECK_RANDOM; i++) {
        int x = (int)check_input(i);
        if (x != INT_MIN)
            CHECK_SAME(mystery(x), listing(x), x);
    }
    return 0;
}
