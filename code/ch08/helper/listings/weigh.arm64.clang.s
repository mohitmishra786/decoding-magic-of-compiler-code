// Clang 23.1.8, arm64
// clang -std=c17 -O2 -S c/helper.c
weigh:
        cmp     w1, #1
        b.lt    .LBB2_3
        stp     x29, x30, [sp, #-32]!
        stp     x20, x19, [sp, #16]
        mov     x19, x0
        mov     w0, w2
        mov     x29, sp
        mov     w20, w1
        bl      weight
        cmp     w20, #4
        mov     w9, w20
        b.hs    .LBB2_4
        mov     x10, xzr
        mov     w8, wzr
        b       .LBB2_13
.LBB2_3:
        mov     w0, wzr
        ret
.LBB2_4:
        cmp     w20, #16
        b.hs    .LBB2_6
        mov     x10, xzr
        mov     w8, wzr
        b       .LBB2_10
.LBB2_6:
        movi    v0.2d, #0000000000000000
        movi    v1.2d, #0000000000000000
        and     x11, x9, #0xc
        movi    v2.2d, #0000000000000000
        movi    v3.2d, #0000000000000000
        and     x10, x9, #0x7ffffff0
        fmov    s4, w0
        add     x8, x19, #32
        and     x12, x9, #0x7ffffff0
.LBB2_7:
        ldp     q5, q6, [x8, #-32]
        subs    x12, x12, #16
        ldp     q7, q16, [x8], #64
        mla     v0.4s, v5.4s, v4.s[0]
        mla     v1.4s, v6.4s, v4.s[0]
        mla     v2.4s, v7.4s, v4.s[0]
        mla     v3.4s, v16.4s, v4.s[0]
        b.ne    .LBB2_7
        add     v0.4s, v1.4s, v0.4s
        add     v1.4s, v3.4s, v2.4s
        cmp     x10, x9
        add     v0.4s, v1.4s, v0.4s
        addv    s0, v0.4s
        fmov    w8, s0
        b.eq    .LBB2_15
        cbz     x11, .LBB2_13
.LBB2_10:
        movi    v0.2d, #0000000000000000
        mov     x11, x10
        fmov    s1, w0
        and     x10, x9, #0x7ffffffc
        mov     v0.s[0], w8
        add     x8, x19, x11, lsl #2
        sub     x11, x11, x10
.LBB2_11:
        ldr     q2, [x8], #16
        adds    x11, x11, #4
        mla     v0.4s, v2.4s, v1.s[0]
        b.ne    .LBB2_11
        addv    s0, v0.4s
        cmp     x10, x9
        fmov    w8, s0
        b.eq    .LBB2_15
.LBB2_13:
        add     x11, x19, x10, lsl #2
        sub     x9, x9, x10
.LBB2_14:
        ldr     w10, [x11], #4
        subs    x9, x9, #1
        madd    w8, w0, w10, w8
        b.ne    .LBB2_14
.LBB2_15:
        ldp     x20, x19, [sp, #16]
        ldp     x29, x30, [sp], #32
        mov     w0, w8
        ret
