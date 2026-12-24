// GCC 16.2.0, arm64
// gcc -std=c17 -O2 -fno-unroll-loops -S c/sum.c
sum_kahan:
        cbz     x1, .L10
        movi    v31.2s, #0
        add     x1, x0, x1, lsl 2
        fmov    s0, s31
.L9:
        ldr     s1, [x0], 4
        fmov    s30, s0
        fsub    s31, s1, s31
        fadd    s0, s0, s31
        fsub    s30, s0, s30
        fsub    s31, s30, s31
        cmp     x1, x0
        bne     .L9
        ret
.L10:
        movi    v0.2s, #0
        ret
