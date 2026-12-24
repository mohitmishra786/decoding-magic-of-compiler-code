// Clang 23.1.8, arm64
// clang -std=c17 -O2 -S c/work.c
sum_kept:
        cmp     w1, #1
        b.lt    .LBB2_3
        cmp     w1, #4
        mov     w8, w1
        b.hs    .LBB2_4
        mov     x9, xzr
        mov     w10, wzr
        b       .LBB2_13
.LBB2_3:
        mov     w10, wzr
        ret
.LBB2_4:
        cmp     w1, #16
        b.hs    .LBB2_6
        mov     x9, xzr
        mov     w10, wzr
        b       .LBB2_10
.LBB2_6:
        movi    v0.2d, #0000000000000000
        movi    v1.2d, #0000000000000000
        and     x11, x8, #0xc
        movi    v2.2d, #0000000000000000
        movi    v3.2d, #0000000000000000
        and     x9, x8, #0x7ffffff0
        add     x10, x0, #32
        and     x12, x8, #0x7ffffff0
.LBB2_7:
        ldp     q4, q5, [x10, #-32]
        subs    x12, x12, #16
        ldp     q6, q7, [x10], #64
        add     v0.4s, v4.4s, v0.4s
        add     v1.4s, v5.4s, v1.4s
        add     v2.4s, v6.4s, v2.4s
        add     v3.4s, v7.4s, v3.4s
        b.ne    .LBB2_7
        add     v0.4s, v1.4s, v0.4s
        cmp     x9, x8
        add     v0.4s, v2.4s, v0.4s
        add     v0.4s, v3.4s, v0.4s
        addv    s0, v0.4s
        fmov    w10, s0
        b.eq    .LBB2_15
        cbz     x11, .LBB2_13
.LBB2_10:
        movi    v0.2d, #0000000000000000
        mov     x11, x9
        and     x9, x8, #0x7ffffffc
        mov     v0.s[0], w10
        add     x10, x0, x11, lsl #2
        sub     x11, x11, x9
.LBB2_11:
        ldr     q1, [x10], #16
        adds    x11, x11, #4
        add     v0.4s, v1.4s, v0.4s
        b.ne    .LBB2_11
        addv    s0, v0.4s
        cmp     x9, x8
        fmov    w10, s0
        b.eq    .LBB2_15
.LBB2_13:
        add     x11, x0, x9, lsl #2
        sub     x8, x8, x9
.LBB2_14:
        ldr     w9, [x11], #4
        subs    x8, x8, #1
        add     w10, w9, w10
        b.ne    .LBB2_14
.LBB2_15:
        ret
