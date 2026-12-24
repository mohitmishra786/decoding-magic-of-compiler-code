// rustc 1.100.1, arm64
// rustc --crate-type=lib --emit=asm -O rust/dot.rs
dot_zip:
        cmp     x1, x3
        csel    x9, x1, x3, lo
        cbz     x9, .LBB3_3
        cmp     x9, #4
        b.hs    .LBB3_4
        mov     w8, wzr
        mov     x10, xzr
        b       .LBB3_13
.LBB3_3:
        mov     w8, wzr
        mov     w0, w8
        ret
.LBB3_4:
        cmp     x9, #16
        b.hs    .LBB3_6
        mov     x10, xzr
        mov     w8, wzr
        b       .LBB3_10
.LBB3_6:
        movi    v0.2d, #0000000000000000
        movi    v1.2d, #0000000000000000
        and     x11, x9, #0xc
        movi    v2.2d, #0000000000000000
        movi    v3.2d, #0000000000000000
        and     x10, x9, #0x1ffffffffffffff0
        add     x8, x0, #32
        add     x12, x2, #32
        and     x13, x9, #0x1ffffffffffffff0
.LBB3_7:
        ldp     q4, q5, [x8, #-32]
        subs    x13, x13, #16
        ldp     q6, q7, [x8], #64
        ldp     q16, q17, [x12, #-32]
        ldp     q18, q19, [x12], #64
        mla     v0.4s, v16.4s, v4.4s
        mla     v1.4s, v17.4s, v5.4s
        mla     v2.4s, v18.4s, v6.4s
        mla     v3.4s, v19.4s, v7.4s
        b.ne    .LBB3_7
        add     v0.4s, v1.4s, v0.4s
        add     v1.4s, v3.4s, v2.4s
        cmp     x9, x10
        add     v0.4s, v1.4s, v0.4s
        addv    s0, v0.4s
        fmov    w8, s0
        b.eq    .LBB3_15
        cbz     x11, .LBB3_13
.LBB3_10:
        movi    v0.2d, #0000000000000000
        lsl     x12, x10, #2
        mov     x11, x10
        and     x10, x9, #0x1ffffffffffffffc
        mov     v0.s[0], w8
        sub     x8, x11, x10
        add     x11, x2, x12
        add     x12, x0, x12
.LBB3_11:
        ldr     q1, [x12], #16
        adds    x8, x8, #4
        ldr     q2, [x11], #16
        mla     v0.4s, v2.4s, v1.4s
        b.ne    .LBB3_11
        addv    s0, v0.4s
        cmp     x9, x10
        fmov    w8, s0
        b.eq    .LBB3_15
.LBB3_13:
        lsl     x12, x10, #2
        sub     x9, x9, x10
        add     x11, x0, x12
        add     x12, x2, x12
.LBB3_14:
        ldr     w10, [x11], #4
        subs    x9, x9, #1
        ldr     w13, [x12], #4
        madd    w8, w13, w10, w8
        b.ne    .LBB3_14
.LBB3_15:
        mov     w0, w8
        ret
