// Clang 23.1.8, arm64
// clang -std=c17 -O3 -S c/dot.c
dot:
        cmp     w2, #1
        b.lt    .LBB0_3
        cmp     w2, #4
        mov     w9, w2
        b.hs    .LBB0_4
        mov     x10, xzr
        mov     w8, wzr
        b       .LBB0_13
.LBB0_3:
        mov     w8, wzr
        mov     w0, w8
        ret
.LBB0_4:
        cmp     w2, #16
        b.hs    .LBB0_6
        mov     x10, xzr
        mov     w8, wzr
        b       .LBB0_10
.LBB0_6:
        movi    v0.2d, #0000000000000000
        movi    v1.2d, #0000000000000000
        and     x11, x9, #0xc
        movi    v2.2d, #0000000000000000
        movi    v3.2d, #0000000000000000
        and     x10, x9, #0x7ffffff0
        add     x8, x0, #32
        add     x12, x1, #32
        and     x13, x9, #0x7ffffff0
.LBB0_7:
        ldp     q4, q5, [x8, #-32]
        subs    x13, x13, #16
        ldp     q6, q7, [x8], #64
        ldp     q16, q17, [x12, #-32]
        ldp     q18, q19, [x12], #64
        mla     v0.4s, v16.4s, v4.4s
        mla     v1.4s, v17.4s, v5.4s
        mla     v2.4s, v18.4s, v6.4s
        mla     v3.4s, v19.4s, v7.4s
        b.ne    .LBB0_7
        add     v0.4s, v1.4s, v0.4s
        add     v1.4s, v3.4s, v2.4s
        cmp     x10, x9
        add     v0.4s, v1.4s, v0.4s
        addv    s0, v0.4s
        fmov    w8, s0
        b.eq    .LBB0_15
        cbz     x11, .LBB0_13
.LBB0_10:
        movi    v0.2d, #0000000000000000
        lsl     x12, x10, #2
        mov     x11, x10
        and     x10, x9, #0x7ffffffc
        mov     v0.s[0], w8
        sub     x8, x11, x10
        add     x11, x1, x12
        add     x12, x0, x12
.LBB0_11:
        ldr     q1, [x12], #16
        adds    x8, x8, #4
        ldr     q2, [x11], #16
        mla     v0.4s, v2.4s, v1.4s
        b.ne    .LBB0_11
        addv    s0, v0.4s
        cmp     x10, x9
        fmov    w8, s0
        b.eq    .LBB0_15
.LBB0_13:
        lsl     x12, x10, #2
        sub     x9, x9, x10
        add     x11, x1, x12
        add     x12, x0, x12
.LBB0_14:
        ldr     w10, [x12], #4
        subs    x9, x9, #1
        ldr     w13, [x11], #4
        madd    w8, w13, w10, w8
        b.ne    .LBB0_14
.LBB0_15:
        mov     w0, w8
        ret
