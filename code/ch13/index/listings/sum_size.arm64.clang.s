// Clang 23.1.8, arm64
// clang -std=c17 -O3 -S c/index.c
sum_size:
        cbz     x2, .LBB2_3
        cmp     x2, #4
        b.hs    .LBB2_4
        mov     x9, xzr
        mov     w8, wzr
        b       .LBB2_13
.LBB2_3:
        mov     w8, wzr
        mov     w0, w8
        ret
.LBB2_4:
        cmp     x2, #16
        b.hs    .LBB2_6
        mov     x9, xzr
        mov     w8, wzr
        b       .LBB2_10
.LBB2_6:
        movi    v0.2d, #0000000000000000
        movi    v1.2d, #0000000000000000
        add     x8, x0, x1, lsl #2
        movi    v2.2d, #0000000000000000
        movi    v3.2d, #0000000000000000
        and     x10, x2, #0xc
        and     x9, x2, #0xfffffffffffffff0
        add     x8, x8, #32
        and     x11, x2, #0xfffffffffffffff0
.LBB2_7:
        ldp     q4, q5, [x8, #-32]
        subs    x11, x11, #16
        ldp     q6, q7, [x8], #64
        add     v0.4s, v4.4s, v0.4s
        add     v1.4s, v5.4s, v1.4s
        add     v2.4s, v6.4s, v2.4s
        add     v3.4s, v7.4s, v3.4s
        b.ne    .LBB2_7
        add     v0.4s, v1.4s, v0.4s
        cmp     x2, x9
        add     v0.4s, v2.4s, v0.4s
        add     v0.4s, v3.4s, v0.4s
        addv    s0, v0.4s
        fmov    w8, s0
        b.eq    .LBB2_15
        cbz     x10, .LBB2_13
.LBB2_10:
        movi    v0.2d, #0000000000000000
        mov     x10, x9
        lsl     x9, x9, #2
        add     x11, x9, x1, lsl #2
        and     x9, x2, #0xfffffffffffffffc
        mov     v0.s[0], w8
        sub     x8, x10, x9
        add     x10, x0, x11
.LBB2_11:
        ldr     q1, [x10], #16
        adds    x8, x8, #4
        add     v0.4s, v1.4s, v0.4s
        b.ne    .LBB2_11
        addv    s0, v0.4s
        cmp     x2, x9
        fmov    w8, s0
        b.eq    .LBB2_15
.LBB2_13:
        lsl     x10, x9, #2
        sub     x9, x2, x9
        add     x10, x10, x1, lsl #2
        add     x10, x0, x10
.LBB2_14:
        ldr     w11, [x10], #4
        subs    x9, x9, #1
        add     w8, w11, w8
        b.ne    .LBB2_14
.LBB2_15:
        mov     w0, w8
        ret
