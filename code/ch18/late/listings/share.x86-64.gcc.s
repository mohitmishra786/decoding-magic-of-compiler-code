# GCC 16.2.0, x86-64
# gcc -std=c17 -O2 -S -masm=intel c/late.c
share:
        mov     eax, edi
        test    esi, esi
        je      .L5
        cdq
        idiv    esi
        ret
.L5:
        mov     eax, -1
        ret
