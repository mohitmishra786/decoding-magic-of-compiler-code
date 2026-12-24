// GCC 16.2.0, arm64
// gcc -std=c17 -O2 -S c/poly.c
estrin:
        ldp     d30, d31, [x0, 48]
        fmul    d29, d0, d0
        fmul    d31, d0, d31
        fadd    d31, d31, d30
        ldp     d28, d30, [x0, 32]
        fmul    d31, d31, d29
        fmul    d30, d0, d30
        fadd    d30, d30, d28
        fadd    d31, d31, d30
        fmul    d30, d29, d29
        fmul    d31, d31, d30
        ldp     d28, d30, [x0, 16]
        fmul    d30, d0, d30
        fadd    d30, d30, d28
        fmul    d30, d30, d29
        ldp     d29, d28, [x0]
        fmul    d0, d0, d28
        fadd    d0, d0, d29
        fadd    d0, d30, d0
        fadd    d0, d31, d0
        ret
