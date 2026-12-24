# GCC 16.2.0, x86-64
# gcc -std=c17 -O2 -S -masm=intel c/recursion.c
factorial_tail:
        mov     eax, esi
        test    edi, edi
        je      .L14
        test    dil, 1
        je      .L11
        imul    eax, edi
        sub     edi, 1
        je      .L25
.L11:
        imul    eax, edi
        lea     edx, [rdi-1]
        imul    eax, edx
        sub     edi, 2
        jne     .L11
.L14:
        ret
.L25:
        ret
