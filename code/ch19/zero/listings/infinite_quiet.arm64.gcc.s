// GCC 16.2.0, arm64
// gcc -std=c17 -O2 -fno-trapping-math -S c/zero.c
infinite:
        mov     x0, 9218868437227405312
        fmov    d0, x0
        ret
