// rustc 1.100.1, arm64
// rustc --crate-type=lib --emit=asm -O rust/dot.rs
dot_slice:
        stp     x29, x30, [sp, #-16]!
        mov     x29, sp
        cmp     x4, x1
        b.hi    .LBB2_18
        cmp     x4, x3
        b.hi    .LBB2_19
        cbz     x4, .LBB2_5
        cmp     x4, #4
        b.hs    .LBB2_6
        mov     w8, wzr
        mov     x9, xzr
        b       .LBB2_15
.LBB2_5:
        mov     w8, wzr
        mov     w0, w8
        ldp     x29, x30, [sp], #16
        ret
.LBB2_6:
        cmp     x4, #16
        b.hs    .LBB2_8
        mov     x9, xzr
        mov     w8, wzr
        b       .LBB2_12
.LBB2_8:
        movi    v0.2d, #0000000000000000
        movi    v1.2d, #0000000000000000
        and     x10, x4, #0xc
        movi    v2.2d, #0000000000000000
        movi    v3.2d, #0000000000000000
        and     x9, x4, #0xfffffffffffffff0
        add     x8, x0, #32
        add     x11, x2, #32
        and     x12, x4, #0xfffffffffffffff0
.LBB2_9:
        ldp     q4, q5, [x8, #-32]
        subs    x12, x12, #16
        ldp     q6, q7, [x8], #64
        ldp     q16, q17, [x11, #-32]
        ldp     q18, q19, [x11], #64
        mla     v0.4s, v16.4s, v4.4s
        mla     v1.4s, v17.4s, v5.4s
        mla     v2.4s, v18.4s, v6.4s
        mla     v3.4s, v19.4s, v7.4s
        b.ne    .LBB2_9
        add     v0.4s, v1.4s, v0.4s
        add     v1.4s, v3.4s, v2.4s
        cmp     x4, x9
        add     v0.4s, v1.4s, v0.4s
        addv    s0, v0.4s
        fmov    w8, s0
        b.eq    .LBB2_17
        cbz     x10, .LBB2_15
.LBB2_12:
        movi    v0.2d, #0000000000000000
        lsl     x11, x9, #2
        mov     x10, x9
        and     x9, x4, #0xfffffffffffffffc
        mov     v0.s[0], w8
        sub     x8, x10, x9
        add     x10, x2, x11
        add     x11, x0, x11
.LBB2_13:
        ldr     q1, [x11], #16
        adds    x8, x8, #4
        ldr     q2, [x10], #16
        mla     v0.4s, v2.4s, v1.4s
        b.ne    .LBB2_13
        addv    s0, v0.4s
        cmp     x4, x9
        fmov    w8, s0
        b.eq    .LBB2_17
.LBB2_15:
        lsl     x11, x9, #2
        sub     x9, x4, x9
        add     x10, x2, x11
        add     x11, x0, x11
.LBB2_16:
        ldr     w12, [x11], #4
        subs    x9, x9, #1
        ldr     w13, [x10], #4
        madd    w8, w13, w12, w8
        b.ne    .LBB2_16
.LBB2_17:
        mov     w0, w8
        ldp     x29, x30, [sp], #16
        ret
.LBB2_18:
        adrp    x3, .Lanon.4
        add     x3, x3, :lo12:.Lanon.4
        mov     x0, xzr
        mov     x2, x1
        mov     x1, x4
        bl      slice_index_fail
.LBB2_19:
        adrp    x8, .Lanon.3
        add     x8, x8, :lo12:.Lanon.3
        mov     x0, xzr
        mov     x1, x4
        mov     x2, x3
        mov     x3, x8
        bl      slice_index_fail
.Lanon.3:
        .xword  .Lanon.0
.Lanon.4:
        .xword  .Lanon.0
