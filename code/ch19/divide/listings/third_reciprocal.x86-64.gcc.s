# GCC 16.2.0, x86-64
# gcc -std=c17 -O2 -freciprocal-math -S -masm=intel c/divide.c
third:
        mulsd   xmm0, QWORD PTR .LC0[rip]
        ret
.LC0:
        .long   1431655765
        .long   1070945621
