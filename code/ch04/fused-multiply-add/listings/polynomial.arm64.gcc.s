// GCC 16.2.0, arm64
// gcc -std=c17 -O2 -S c/poly.c
polynomial:
        fmov    s31, 3.0e+0
        fmov    s30, 1.0e+0
        fmul    s31, s0, s31
        fmul    s31, s31, s0
        fadd    s0, s0, s0
        fadd    s0, s31, s0
        fadd    s0, s0, s30
        ret
