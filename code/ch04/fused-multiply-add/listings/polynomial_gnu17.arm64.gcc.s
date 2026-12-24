// GCC 16.2.0, arm64
// gcc -O2 -std=gnu17 -S c/poly.c
polynomial:
        fmov    s31, 3.0e+0
        fadd    s30, s0, s0
        fmov    s29, 1.0e+0
        fmul    s31, s0, s31
        fmadd   s0, s31, s0, s30
        fadd    s0, s0, s29
        ret
