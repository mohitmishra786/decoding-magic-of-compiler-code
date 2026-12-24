# Clang 23.1.8, x86-64
# clang -std=c17 -O2 -S -masm=intel c/fdiv.c
div_by_4:
        mulss   xmm0, dword ptr [rip + .LCPI0_0]
        ret
.LCPI0_0:
        .long   0x3e800000
