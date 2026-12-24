// Clang 23.1.8, arm64
// clang -std=c17 -O2 -S c/fdiv.c
div_by_3:
        fmov    s1, #3.00000000
        fdiv    s0, s0, s1
        ret
