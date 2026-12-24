# Clang 23.1.8, x86-64
# clang -std=c17 -O2 -freciprocal-math -S -masm=intel c/divide.c
third:
        mulsd   xmm0, qword ptr [rip + .LCPI0_0]
        ret
.LCPI0_0:
        .quad   0x3fd5555555555555
