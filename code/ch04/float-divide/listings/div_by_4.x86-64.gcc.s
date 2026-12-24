# GCC 16.2.0, x86-64
# gcc -std=c17 -O2 -S -masm=intel c/fdiv.c
div_by_4:
        mulss   xmm0, DWORD PTR .LC0[rip]
        ret
.LC0:
        .long   1048576000
