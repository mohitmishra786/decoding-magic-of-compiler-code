// Clang 23.1.8, arm64
// clang -std=c17 -O2 -S c/ops.c
larger:
        cmp     w0, w1
        csel    w0, w0, w1, gt
        ret
