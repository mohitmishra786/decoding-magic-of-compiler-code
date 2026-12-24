# GCC 16.2.0, x86-64-v3
# gcc -O2 -std=gnu17 -march=x86-64-v3 -S -masm=intel c/poly.c
polynomial:
        vmovaps xmm1, xmm0
        vmulss  xmm0, xmm0, DWORD PTR .LC0[rip]
        vaddss  xmm2, xmm1, xmm1
        vfmadd132ss xmm0, xmm2, xmm1
        vaddss  xmm0, xmm0, DWORD PTR .LC1[rip]
        ret
.LC0:
        .long   1077936128
.LC1:
        .long   1065353216
