# GCC 16.2.0, x86-64
# gcc -std=c17 -O2 -S -masm=intel c/lea.c
two_products:
        lea     eax, [rdi+rdi*8]
        lea     eax, [rax+rsi*8]
        sub     eax, esi
        add     eax, 3
        ret
