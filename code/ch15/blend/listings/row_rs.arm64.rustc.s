// rustc 1.100.1, arm64
// rustc --crate-type=lib --emit=asm -O rust/blend.rs
row_rs:
        cmp     x1, x3
        csel    x8, x1, x3, lo
        cmp     x8, x5
        csel    x8, x8, x5, lo
        cbz     x8, .LBB0_8
        cmp     x8, #8
        b.hs    .LBB0_3
        mov     x9, xzr
        b       .LBB0_6
.LBB0_3:
        movi    v0.4s, #3
        movi    v1.4s, #5
        and     x9, x8, #0x1ffffffffffffff8
        movi    v2.4s, #4
        add     x10, x4, #16
        add     x11, x2, #16
        add     x12, x0, #16
        and     x13, x8, #0x1ffffffffffffff8
.LBB0_4:
        ldp     q3, q4, [x10, #-16]
        subs    x13, x13, #8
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
        stp     q3, q4, [x12, #-16]
        add     x12, x12, #32
        b.ne    .LBB0_4
        cmp     x8, x9
        b.eq    .LBB0_8
.LBB0_6:
        lsl     x11, x9, #2
        sub     x8, x8, x9
        add     x9, x4, x11
        add     x10, x2, x11
        add     x11, x0, x11
.LBB0_7:
        ldr     w12, [x10], #4
        subs    x8, x8, #1
        ldr     w13, [x9], #4
        add     w12, w12, w12, lsl #1
        add     w13, w13, w13, lsl #2
        add     w12, w12, w13
        add     w12, w12, #4
        asr     w12, w12, #3
        str     w12, [x11], #4
        b.ne    .LBB0_7
.LBB0_8:
        ret
