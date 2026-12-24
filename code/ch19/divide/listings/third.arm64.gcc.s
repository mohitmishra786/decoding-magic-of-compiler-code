// GCC 16.2.0, arm64
// gcc -std=c17 -O2 -S c/divide.c
third:
        fmov    d31, 3.0e+0
        fdiv    d0, d0, d31
        ret
