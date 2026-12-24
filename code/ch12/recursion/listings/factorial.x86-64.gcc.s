# GCC 16.2.0, x86-64
# gcc -std=c17 -O2 -S -masm=intel c/recursion.c
factorial:
        mov     eax, 1
        test    edi, edi
        je      .L1
.L2:
        imul    eax, edi
        sub     edi, 1
        jne     .L2
.L1:
        ret
