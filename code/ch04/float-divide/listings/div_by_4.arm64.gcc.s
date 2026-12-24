// GCC 16.2.0, arm64
// gcc -std=c17 -O2 -S c/fdiv.c
div_by_4:
        fmov    s31, 2.5e-1
        fmul    s0, s0, s31
        ret
