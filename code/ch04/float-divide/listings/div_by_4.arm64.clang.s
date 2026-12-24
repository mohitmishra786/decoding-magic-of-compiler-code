// Clang 23.1.8, arm64
// clang -std=c17 -O2 -S c/fdiv.c
div_by_4:
        fmov    s1, #0.25000000
        fmul    s0, s0, s1
        ret
