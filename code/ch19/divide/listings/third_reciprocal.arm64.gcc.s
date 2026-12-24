// GCC 16.2.0, arm64
// gcc -std=c17 -O2 -freciprocal-math -S c/divide.c
third:
        mov     x0, 6148914691236517205
        movk    x0, 0x3fd5, lsl 48
        fmov    d31, x0
        fmul    d0, d0, d31
        ret
