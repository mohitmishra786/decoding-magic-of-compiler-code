# GCC 16.2.0, x86-64
# gcc -std=c17 -O2 -freciprocal-math -S -masm=intel c/fdiv.c
div_by_3:
        mulss   xmm0, DWORD PTR .LC1[rip]
        ret
.LC1:
        .long   1051372203
