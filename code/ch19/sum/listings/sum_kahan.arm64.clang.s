// Clang 23.1.8, arm64
// clang -std=c17 -O2 -fno-unroll-loops -S c/sum.c
sum_kahan:
        movi    d0, #0000000000000000
        cbz     x1, .LBB1_3
        movi    d1, #0000000000000000
.LBB1_2:
        ldr     s2, [x0], #4
        subs    x1, x1, #1
        fsub    s1, s2, s1
        fmov    s2, s0
        fadd    s0, s0, s1
        fsub    s2, s0, s2
        fsub    s1, s2, s1
        b.ne    .LBB1_2
.LBB1_3:
        ret
