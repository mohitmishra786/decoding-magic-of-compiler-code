# GCC 16.2.0, x86-64
# gcc -std=c17 -O2 -S -masm=intel c/lea.c
times5_plus7:
        lea     eax, [rdi+7+rdi*4]
        ret
