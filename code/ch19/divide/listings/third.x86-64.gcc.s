# GCC 16.2.0, x86-64
# gcc -std=c17 -O2 -S -masm=intel c/divide.c
third:
        divsd   xmm0, QWORD PTR .LC0[rip]
        ret
.LC0:
        .long   0
        .long   1074266112
