// Clang 23.1.8, arm64
// clang -std=c17 -O2 -freciprocal-math -S c/divide.c
third:
        mov     x8, #6148914691236517205
        movk    x8, #16341, lsl #48
        fmov    d1, x8
        fmul    d0, d0, d1
        ret
