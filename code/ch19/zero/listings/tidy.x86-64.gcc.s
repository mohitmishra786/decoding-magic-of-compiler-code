# GCC 16.2.0, x86-64
# gcc -std=c17 -O2 -S -masm=intel c/zero.c
tidy:
        pxor    xmm1, xmm1
        addsd   xmm0, xmm1
        ret
