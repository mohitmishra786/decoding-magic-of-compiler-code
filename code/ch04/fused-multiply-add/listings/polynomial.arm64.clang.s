// Clang 23.1.8, arm64
// clang -std=c17 -O2 -S c/poly.c
polynomial:
        fmov    s1, #3.00000000
        fadd    s2, s0, s0
        fmul    s1, s0, s1
        fmadd   s0, s1, s0, s2
        fmov    s1, #1.00000000
        fadd    s0, s0, s1
        ret
