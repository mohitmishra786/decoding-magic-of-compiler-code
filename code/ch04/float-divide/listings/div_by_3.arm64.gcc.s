// GCC 16.2.0, arm64
// gcc -std=c17 -O2 -S c/fdiv.c
div_by_3:
        fmov    s31, 3.0e+0
        fdiv    s0, s0, s31
        ret
