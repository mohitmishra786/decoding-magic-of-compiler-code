# Clang 23.1.8, x86-64-v3
# clang -O2 -std=gnu17 -march=x86-64-v3 -S -masm=intel c/poly.c
polynomial:
        vmulss  xmm1, xmm0, dword ptr [rip + .LCPI0_0]
        vaddss  xmm2, xmm0, xmm0
        vfmadd231ss xmm2, xmm0, xmm1
        vaddss  xmm0, xmm2, dword ptr [rip + .LCPI0_1]
        ret
.LCPI0_0:
        .long   0x40400000
.LCPI0_1:
        .long   0x3f800000
