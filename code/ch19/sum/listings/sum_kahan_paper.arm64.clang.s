// Clang 23.1.8, arm64
// clang -std=c17 -O2 -fassociative-math -fno-signed-zeros \
//   -fno-trapping-math -fno-unroll-loops -S c/sum.c
sum_kahan:
        cbz     x1, .LBB1_3
        cmp     x1, #4
        b.hs    .LBB1_4
        movi    d0, #0000000000000000
        mov     x8, xzr
        b       .LBB1_7
.LBB1_3:
        movi    d0, #0000000000000000
        ret
.LBB1_4:
        movi    v0.2d, #0000000000000000
        and     x8, x1, #0xfffffffffffffffc
        mov     x9, x0
        and     x10, x1, #0xfffffffffffffffc
.LBB1_5:
        ldr     q1, [x9], #16
        subs    x10, x10, #4
        fadd    v0.4s, v1.4s, v0.4s
        b.ne    .LBB1_5
        faddp   v0.4s, v0.4s, v0.4s
        cmp     x1, x8
        faddp   s0, v0.2s
        b.eq    .LBB1_9
.LBB1_7:
        add     x9, x0, x8, lsl #2
        sub     x8, x1, x8
.LBB1_8:
        ldr     s1, [x9], #4
        subs    x8, x8, #1
        fadd    s0, s1, s0
        b.ne    .LBB1_8
.LBB1_9:
        ret
