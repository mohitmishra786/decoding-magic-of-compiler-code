// Clang 23.1.8, arm64
// clang -std=c17 -O2 -fopenmp -S c/scale.c
scale_serial:
        cmp     w1, #1
        b.lt    .LBB0_8
        cmp     w1, #8
        mov     w8, w1
        b.hs    .LBB0_3
        mov     x9, xzr
        b       .LBB0_6
.LBB0_3:
        and     x9, x8, #0x7ffffff8
        add     x10, x0, #16
        and     x11, x8, #0x7ffffff8
.LBB0_4:
        ldp     q1, q2, [x10, #-16]
        subs    x11, x11, #8
        fmul    v1.4s, v1.4s, v0.s[0]
        fmul    v2.4s, v2.4s, v0.s[0]
        stp     q1, q2, [x10, #-16]
        add     x10, x10, #32
        b.ne    .LBB0_4
        cmp     x9, x8
        b.eq    .LBB0_8
.LBB0_6:
        add     x10, x0, x9, lsl #2
        sub     x8, x8, x9
.LBB0_7:
        ldr     s1, [x10]
        subs    x8, x8, #1
        fmul    s1, s0, s1
        str     s1, [x10], #4
        b.ne    .LBB0_7
.LBB0_8:
        ret
