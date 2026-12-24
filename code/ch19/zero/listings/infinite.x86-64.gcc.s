# GCC 16.2.0, x86-64
# gcc -std=c17 -O2 -S -masm=intel c/zero.c
infinite:
        movsd   xmm0, QWORD PTR .LC1[rip]
        pxor    xmm1, xmm1
        divsd   xmm0, xmm1
        ret
.LC1:
        .long   0
        .long   1072693248
