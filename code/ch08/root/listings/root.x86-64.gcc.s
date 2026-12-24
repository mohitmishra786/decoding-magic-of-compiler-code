# GCC 16.2.0, x86-64
# gcc -std=c17 -O2 -S -masm=intel c/root.c
root:
        pxor    xmm1, xmm1
        ucomiss xmm1, xmm0
        ja      .L10
        sqrtss  xmm0, xmm0
        ret
.L10:
        jmp     sqrtf
