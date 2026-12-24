// Clang 23.1.8, arm64
// clang -std=c17 -O2 -fno-trapping-math -S c/zero.c
infinite:
        mov     x8, #9218868437227405312
        fmov    d0, x8
        ret
