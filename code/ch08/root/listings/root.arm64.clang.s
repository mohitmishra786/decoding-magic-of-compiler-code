// Clang 23.1.8, arm64
// clang -std=c17 -O2 -S c/root.c
root:
        fsqrt   s1, s0
        fcmp    s1, s1
        b.vs    .LBB0_2
        fmov    s0, s1
        ret
.LBB0_2:
        b       sqrtf
