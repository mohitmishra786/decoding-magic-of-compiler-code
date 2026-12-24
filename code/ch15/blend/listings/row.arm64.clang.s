// Clang 23.1.8, arm64
// clang -std=c17 -O2 -S c/blend.c
row:
        cbz     x3, .LBB0_8
        cmp     x3, #8
        b.hs    .LBB0_3
        mov     x8, xzr
        b       .LBB0_6
.LBB0_3:
        movi    v0.4s, #3
        movi    v1.4s, #5
        and     x8, x3, #0xfffffffffffffff8
        movi    v2.4s, #4
        add     x9, x0, #16
        add     x10, x2, #16
        add     x11, x1, #16
        and     x12, x3, #0xfffffffffffffff8
.LBB0_4:
        ldp     q3, q4, [x10, #-16]
        subs    x12, x12, #8
        ldp     q5, q6, [x11, #-16]
        add     x10, x10, #32
        add     x11, x11, #32
        mul     v3.4s, v3.4s, v1.4s
        mul     v4.4s, v4.4s, v1.4s
        mla     v3.4s, v5.4s, v0.4s
        mla     v4.4s, v6.4s, v0.4s
        add     v3.4s, v3.4s, v2.4s
        add     v4.4s, v4.4s, v2.4s
        sshr    v3.4s, v3.4s, #3
        sshr    v4.4s, v4.4s, #3
        stp     q3, q4, [x9, #-16]
        add     x9, x9, #32
        b.ne    .LBB0_4
        cmp     x3, x8
        b.eq    .LBB0_8
.LBB0_6:
        lsl     x11, x8, #2
        sub     x8, x3, x8
        add     x9, x0, x11
        add     x10, x2, x11
        add     x11, x1, x11
.LBB0_7:
        ldr     w12, [x11], #4
        subs    x8, x8, #1
        ldr     w13, [x10], #4
        add     w12, w12, w12, lsl #1
        add     w13, w13, w13, lsl #2
        add     w12, w12, w13
        add     w12, w12, #4
        asr     w12, w12, #3
        str     w12, [x9], #4
        b.ne    .LBB0_7
.LBB0_8:
        ret
