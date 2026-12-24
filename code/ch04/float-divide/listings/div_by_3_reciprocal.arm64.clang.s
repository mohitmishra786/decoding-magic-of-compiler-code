// Clang 23.1.8, arm64
// clang -std=c17 -O2 -freciprocal-math -S c/fdiv.c
div_by_3:
        mov     w8, #43691
        movk    w8, #16042, lsl #16
        fmov    s1, w8
        fmul    s0, s0, s1
        ret
