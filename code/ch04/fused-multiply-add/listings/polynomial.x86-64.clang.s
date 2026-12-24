# Clang 23.1.8, x86-64
# clang -std=c17 -O2 -S -masm=intel c/poly.c
polynomial:
        movss   xmm1, dword ptr [rip + .LCPI0_0]
        mulss   xmm1, xmm0
        mulss   xmm1, xmm0
        addss   xmm0, xmm0
        addss   xmm0, xmm1
        addss   xmm0, dword ptr [rip + .LCPI0_1]
        ret
.LCPI0_0:
        .long   0x40400000
.LCPI0_1:
        .long   0x3f800000
