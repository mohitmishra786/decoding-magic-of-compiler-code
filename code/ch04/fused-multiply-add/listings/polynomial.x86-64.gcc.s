# GCC 16.2.0, x86-64
# gcc -std=c17 -O2 -S -masm=intel c/poly.c
polynomial:
        movss   xmm1, DWORD PTR .LC0[rip]
        mulss   xmm1, xmm0
        mulss   xmm1, xmm0
        addss   xmm0, xmm0
        addss   xmm0, xmm1
        addss   xmm0, DWORD PTR .LC1[rip]
        ret
.LC0:
        .long   1077936128
.LC1:
        .long   1065353216
