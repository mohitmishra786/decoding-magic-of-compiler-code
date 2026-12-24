// GCC 16.2.0, arm64
// gcc -std=c17 -O2 -S c/root.c
root:
        fcmp    s0, #0.0
        bpl     .L5
        b       sqrtf
.L5:
        fsqrt   s31, s0
        fmov    s0, s31
        ret
