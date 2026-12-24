# Clang 23.1.8, x86-64
# clang -std=c17 -O2 -fno-trapping-math -S -masm=intel c/zero.c
infinite:
        movsd   xmm0, qword ptr [rip + .LCPI1_0]
        ret
.LCPI1_0:
        .quad   0x7ff0000000000000
