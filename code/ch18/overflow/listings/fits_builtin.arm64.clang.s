// Clang 23.1.8, arm64
// clang -std=c17 -O2 -S c/overflow.c
fits_builtin:
        adds    w8, w0, w1
        cset    w9, vc
        cmp     w8, w2
        csel    w0, wzr, w9, gt
        ret
