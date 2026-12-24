# GCC 16.2.0, x86-64-v3
# gcc -std=c17 -O2 -march=x86-64-v3 -S -masm=intel c/poly.c
polynomial:
        vmulss  xmm1, xmm0, DWORD PTR .LC0[rip]
        vmulss  xmm1, xmm1, xmm0
        vaddss  xmm0, xmm0, xmm0
        vaddss  xmm0, xmm1, xmm0
        vaddss  xmm0, xmm0, DWORD PTR .LC1[rip]
        ret
.LC0:
        .long   1077936128
.LC1:
        .long   1065353216
