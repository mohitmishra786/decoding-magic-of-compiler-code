// Clang 23.1.8, arm64
// clang -std=c17 -O2 -S c/counter.c
sum_into_int:
        cmp     w2, #1
        b.lt    .LBB0_6
        ldr     w10, [x0]
        cmp     w2, #4
        mov     w8, w2
        b.lo    .LBB0_3
        add     x9, x0, #4
        add     x11, x1, x8, lsl #2
        cmp     x1, x9
        ccmp    x0, x11, #2, lo
        b.hs    .LBB0_7
.LBB0_3:
        mov     x9, xzr
.LBB0_4:
        add     x11, x1, x9, lsl #2
        sub     x8, x8, x9
.LBB0_5:
        ldr     w9, [x11], #4
        cmp     w9, #0
        cinc    w10, w10, gt
        subs    x8, x8, #1
        str     w10, [x0]
        b.ne    .LBB0_5
.LBB0_6:
        ret
.LBB0_7:
        cmp     w2, #16
        b.hs    .LBB0_9
        mov     x9, xzr
        b       .LBB0_13
.LBB0_9:
        movi    v0.2d, #0000000000000000
        movi    v1.2d, #0000000000000000
        and     x11, x8, #0xc
        movi    v2.2d, #0000000000000000
        movi    v3.2d, #0000000000000000
        and     x9, x8, #0x7ffffff0
        and     x12, x8, #0x7ffffff0
        mov     v0.s[0], w10
        add     x10, x1, #32
.LBB0_10:
        ldp     q4, q5, [x10, #-32]
        subs    x12, x12, #16
        ldp     q6, q7, [x10], #64
        cmgt    v4.4s, v4.4s, #0
        cmgt    v5.4s, v5.4s, #0
        cmgt    v6.4s, v6.4s, #0
        cmgt    v7.4s, v7.4s, #0
        sub     v0.4s, v0.4s, v4.4s
        sub     v1.4s, v1.4s, v5.4s
        sub     v2.4s, v2.4s, v6.4s
        sub     v3.4s, v3.4s, v7.4s
        b.ne    .LBB0_10
        add     v0.4s, v1.4s, v0.4s
        add     v1.4s, v3.4s, v2.4s
        cmp     x9, x8
        add     v0.4s, v1.4s, v0.4s
        addv    s0, v0.4s
        str     s0, [x0]
        b.eq    .LBB0_6
        fmov    w10, s0
        cbz     x11, .LBB0_4
.LBB0_13:
        movi    v0.2d, #0000000000000000
        mov     x11, x9
        and     x9, x8, #0x7ffffffc
        mov     v0.s[0], w10
        add     x10, x1, x11, lsl #2
        sub     x11, x11, x9
.LBB0_14:
        ldr     q1, [x10], #16
        adds    x11, x11, #4
        cmgt    v1.4s, v1.4s, #0
        sub     v0.4s, v0.4s, v1.4s
        b.ne    .LBB0_14
        addv    s0, v0.4s
        cmp     x9, x8
        fmov    w10, s0
        str     s0, [x0]
        b.eq    .LBB0_6
        b       .LBB0_4
