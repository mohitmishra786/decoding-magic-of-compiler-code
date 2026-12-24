// rustc 1.100.1, arm64
// rustc --crate-type=lib --emit=asm -O rust/sum.rs
sum_int_rs:
        cbz     x1, .LBB1_3
        cmp     x1, #4
        b.hs    .LBB1_4
        mov     x9, xzr
        mov     w8, wzr
        b       .LBB1_13
.LBB1_3:
        mov     w8, wzr
        mov     w0, w8
        ret
.LBB1_4:
        cmp     x1, #16
        b.hs    .LBB1_6
        mov     x9, xzr
        mov     w8, wzr
        b       .LBB1_10
.LBB1_6:
        movi    v0.2d, #0000000000000000
        movi    v1.2d, #0000000000000000
        and     x10, x1, #0xc
        movi    v2.2d, #0000000000000000
        movi    v3.2d, #0000000000000000
        and     x9, x1, #0xfffffffffffffff0
        add     x8, x0, #32
        and     x11, x1, #0xfffffffffffffff0
.LBB1_7:
        ldp     q4, q5, [x8, #-32]
        subs    x11, x11, #16
        ldp     q6, q7, [x8], #64
        add     v0.4s, v4.4s, v0.4s
        add     v1.4s, v5.4s, v1.4s
        add     v2.4s, v6.4s, v2.4s
        add     v3.4s, v7.4s, v3.4s
        b.ne    .LBB1_7
        add     v0.4s, v1.4s, v0.4s
        cmp     x1, x9
        add     v0.4s, v2.4s, v0.4s
        add     v0.4s, v3.4s, v0.4s
        addv    s0, v0.4s
        fmov    w8, s0
        b.eq    .LBB1_15
        cbz     x10, .LBB1_13
.LBB1_10:
        movi    v0.2d, #0000000000000000
        mov     x10, x9
        and     x9, x1, #0xfffffffffffffffc
        mov     v0.s[0], w8
        add     x8, x0, x10, lsl #2
        sub     x10, x10, x9
.LBB1_11:
        ldr     q1, [x8], #16
        adds    x10, x10, #4
        add     v0.4s, v1.4s, v0.4s
        b.ne    .LBB1_11
        addv    s0, v0.4s
        cmp     x1, x9
        fmov    w8, s0
        b.eq    .LBB1_15
.LBB1_13:
        add     x10, x0, x9, lsl #2
        sub     x9, x1, x9
.LBB1_14:
        ldr     w11, [x10], #4
        subs    x9, x9, #1
        add     w8, w11, w8
        b.ne    .LBB1_14
.LBB1_15:
        mov     w0, w8
        ret
