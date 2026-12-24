# GCC 16.2.0, x86-64
# gcc -std=c17 -O2 -fno-trapping-math -S -masm=intel c/zero.c
infinite:
        movsd   xmm0, QWORD PTR .LC1[rip]
        ret
.LC1:
        .long   0
        .long   2146435072
