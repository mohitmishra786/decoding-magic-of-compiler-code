# Clang 23.1.8, x86-64
# clang -std=c17 -O2 -freciprocal-math -S -masm=intel c/fdiv.c
div_by_3:
        mulss   xmm0, dword ptr [rip + .LCPI1_0]
        ret
.LCPI1_0:
        .long   0x3eaaaaab
