// Clang 23.1.8, arm64
// clang -std=c17 -O2 -S c/work.c
sum_returned:
        cmp     w1, #1
        b.lt    .LBB1_3
        cmp     w1, #4
        mov     w9, w1
        b.hs    .LBB1_4
        mov     x10, xzr
        mov     w8, wzr
        b       .LBB1_13
.LBB1_3:
        mov     w8, wzr
        mov     w0, w8
        ret
.LBB1_4:
        cmp     w1, #16
        b.hs    .LBB1_6
        mov     x10, xzr
        mov     w8, wzr
        b       .LBB1_10
.LBB1_6:
        movi    v0.2d, #0000000000000000
        movi    v1.2d, #0000000000000000
        and     x11, x9, #0xc
        movi    v2.2d, #0000000000000000
        movi    v3.2d, #0000000000000000
        and     x10, x9, #0x7ffffff0
        add     x8, x0, #32
        and     x12, x9, #0x7ffffff0
.LBB1_7:
        ldp     q4, q5, [x8, #-32]
        subs    x12, x12, #16
        ldp     q6, q7, [x8], #64
        add     v0.4s, v4.4s, v0.4s
        add     v1.4s, v5.4s, v1.4s
        add     v2.4s, v6.4s, v2.4s
        add     v3.4s, v7.4s, v3.4s
        b.ne    .LBB1_7
        add     v0.4s, v1.4s, v0.4s
        cmp     x10, x9
        add     v0.4s, v2.4s, v0.4s
        add     v0.4s, v3.4s, v0.4s
        addv    s0, v0.4s
        fmov    w8, s0
        b.eq    .LBB1_15
        cbz     x11, .LBB1_13
.LBB1_10:
        movi    v0.2d, #0000000000000000
        mov     x11, x10
        and     x10, x9, #0x7ffffffc
        mov     v0.s[0], w8
        add     x8, x0, x11, lsl #2
        sub     x11, x11, x10
.LBB1_11:
        ldr     q1, [x8], #16
        adds    x11, x11, #4
        add     v0.4s, v1.4s, v0.4s
        b.ne    .LBB1_11
        addv    s0, v0.4s
        cmp     x10, x9
        fmov    w8, s0
        b.eq    .LBB1_15
.LBB1_13:
        add     x11, x0, x10, lsl #2
        sub     x9, x9, x10
.LBB1_14:
        ldr     w10, [x11], #4
        subs    x9, x9, #1
        add     w8, w10, w8
        b.ne    .LBB1_14
.LBB1_15:
        mov     w0, w8
        ret
