// Clang 23.1.8, arm64
// clang -std=c17 -O3 -S c/index.c
sum_int:
        cmp     w2, #1
        b.lt    .LBB0_3
        sxtw    x9, w1
        cmp     w2, #4
        mov     w10, w2
        b.hs    .LBB0_4
        mov     x11, xzr
        mov     w8, wzr
        b       .LBB0_13
.LBB0_3:
        mov     w8, wzr
        mov     w0, w8
        ret
.LBB0_4:
        cmp     w2, #16
        b.hs    .LBB0_6
        mov     x11, xzr
        mov     w8, wzr
        b       .LBB0_10
.LBB0_6:
        movi    v0.2d, #0000000000000000
        movi    v1.2d, #0000000000000000
        add     x8, x0, x9, lsl #2
        movi    v2.2d, #0000000000000000
        movi    v3.2d, #0000000000000000
        and     x12, x10, #0xc
        and     x11, x10, #0x7ffffff0
        add     x8, x8, #32
        and     x13, x10, #0x7ffffff0
.LBB0_7:
        ldp     q4, q5, [x8, #-32]
        subs    x13, x13, #16
        ldp     q6, q7, [x8], #64
        add     v0.4s, v4.4s, v0.4s
        add     v1.4s, v5.4s, v1.4s
        add     v2.4s, v6.4s, v2.4s
        add     v3.4s, v7.4s, v3.4s
        b.ne    .LBB0_7
        add     v0.4s, v1.4s, v0.4s
        cmp     x11, x10
        add     v0.4s, v2.4s, v0.4s
        add     v0.4s, v3.4s, v0.4s
        addv    s0, v0.4s
        fmov    w8, s0
        b.eq    .LBB0_15
        cbz     x12, .LBB0_13
.LBB0_10:
        movi    v0.2d, #0000000000000000
        mov     x12, x11
        lsl     x11, x11, #2
        add     x13, x11, x9, lsl #2
        and     x11, x10, #0x7ffffffc
        mov     v0.s[0], w8
        sub     x8, x12, x11
        add     x12, x0, x13
.LBB0_11:
        ldr     q1, [x12], #16
        adds    x8, x8, #4
        add     v0.4s, v1.4s, v0.4s
        b.ne    .LBB0_11
        addv    s0, v0.4s
        cmp     x11, x10
        fmov    w8, s0
        b.eq    .LBB0_15
.LBB0_13:
        lsl     x12, x11, #2
        sub     x10, x10, x11
        add     x9, x12, x9, lsl #2
        add     x9, x0, x9
.LBB0_14:
        ldr     w11, [x9], #4
        subs    x10, x10, #1
        add     w8, w11, w8
        b.ne    .LBB0_14
.LBB0_15:
        mov     w0, w8
        ret
