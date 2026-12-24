// GCC 16.2.0, arm64
// gcc -std=c17 -O2 -S c/zero.c
infinite:
        movi    d31, #0
        fmov    d0, 1.0e+0
        fdiv    d0, d0, d31
        ret
