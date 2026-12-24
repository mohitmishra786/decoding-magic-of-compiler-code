// rustc 1.100.1, arm64
// rustc --crate-type=lib --emit=asm -O rust/dot.rs
dot_index:
        stp     x29, x30, [sp, #-16]!
        mov     x29, sp
        cbz     x4, .LBB0_3
        cmp     x3, x1
        sub     x8, x4, #1
        csel    x9, x3, x1, lo
        cmp     x9, x8
        csel    x8, x9, x8, lo
        cmp     x8, #16
        b.hs    .LBB0_4
        mov     w8, wzr
        mov     x9, xzr
        b       .LBB0_7
.LBB0_3:
        mov     w8, wzr
        mov     w0, w8
        ldp     x29, x30, [sp], #16
        ret
.LBB0_4:
        add     x8, x8, #1
        mov     w9, #16
        movi    v0.2d, #0000000000000000
        ands    x10, x8, #0xf
        movi    v1.2d, #0000000000000000
        movi    v2.2d, #0000000000000000
        movi    v3.2d, #0000000000000000
        csel    x9, x9, x10, eq
        add     x10, x2, #32
        sub     x9, x8, x9
        add     x8, x0, #32
        mov     x11, x9
.LBB0_5:
        ldp     q4, q5, [x8, #-32]
        subs    x11, x11, #16
        ldp     q6, q7, [x8], #64
        ldp     q16, q17, [x10, #-32]
        ldp     q18, q19, [x10], #64
        mla     v0.4s, v16.4s, v4.4s
        mla     v1.4s, v17.4s, v5.4s
        mla     v2.4s, v18.4s, v6.4s
        mla     v3.4s, v19.4s, v7.4s
        b.ne    .LBB0_5
        add     v0.4s, v1.4s, v0.4s
        add     v1.4s, v3.4s, v2.4s
        add     v0.4s, v1.4s, v0.4s
        addv    s0, v0.4s
        fmov    w8, s0
.LBB0_7:
        cmp     x1, x9
        b.eq    .LBB0_11
        cmp     x3, x9
        b.eq    .LBB0_12
        ldr     w10, [x0, x9, lsl #2]
        ldr     w11, [x2, x9, lsl #2]
        add     x9, x9, #1
        cmp     x4, x9
        madd    w8, w11, w10, w8
        b.ne    .LBB0_7
        mov     w0, w8
        ldp     x29, x30, [sp], #16
        ret
.LBB0_11:
        adrp    x2, .Lanon.1
        add     x2, x2, :lo12:.Lanon.1
        mov     x0, x1
        bl      panic_bounds_check
.LBB0_12:
        adrp    x2, .Lanon.2
        add     x2, x2, :lo12:.Lanon.2
        mov     x0, x3
        mov     x1, x3
        bl      panic_bounds_check
.Lanon.1:
        .xword  .Lanon.0
.Lanon.2:
        .xword  .Lanon.0
