# Clang 23.1.8, x86-64
# clang -std=c17 -O2 -S -masm=intel c/fdiv.c
div_by_3:
        divss   xmm0, dword ptr [rip + .LCPI1_0]
        ret
.LCPI1_0:
        .long   0x40400000
