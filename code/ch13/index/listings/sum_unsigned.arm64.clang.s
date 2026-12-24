// Clang 23.1.8, arm64
// clang -std=c17 -O3 -S c/index.c
sum_unsigned:
        cbz     w2, .LBB1_7
        cmp     w2, #4
        mov     w9, w2
        b.lo    .LBB1_3
        sub     x8, x9, #1
        cmn     w1, w8
        cset    w10, hs
        tst     x8, #0xffffffff00000000
        csinc   w8, w10, wzr, eq
        tbz     w8, #0, .LBB1_8
.LBB1_3:
        mov     x10, xzr
        mov     w8, wzr
.LBB1_4:
        add     w11, w1, w10
        sub     x9, x9, x10
.LBB1_5:
        ldr     w10, [x0, w11, uxtw #2]
        subs    x9, x9, #1
        add     w11, w11, #1
        add     w8, w10, w8
        b.ne    .LBB1_5
.LBB1_6:
        mov     w0, w8
        ret
.LBB1_7:
        mov     w0, wzr
        ret
.LBB1_8:
        cmp     w2, #16
        b.hs    .LBB1_10
        mov     x10, xzr
        mov     w8, wzr
        b       .LBB1_14
.LBB1_10:
        movi    v0.2d, #0000000000000000
        movi    v1.2d, #0000000000000000
        and     x11, x9, #0xc
        movi    v2.2d, #0000000000000000
        movi    v3.2d, #0000000000000000
        and     x10, x9, #0xfffffff0
        mov     w8, w1
        and     x12, x9, #0xfffffff0
.LBB1_11:
        add     x13, x0, w8, uxtw #2
        subs    x12, x12, #16
        add     w8, w8, #16
        ldp     q4, q5, [x13]
        ldp     q6, q7, [x13, #32]
        add     v0.4s, v4.4s, v0.4s
        add     v1.4s, v5.4s, v1.4s
        add     v2.4s, v6.4s, v2.4s
        add     v3.4s, v7.4s, v3.4s
        b.ne    .LBB1_11
        add     v0.4s, v1.4s, v0.4s
        cmp     x10, x9
        add     v0.4s, v2.4s, v0.4s
        add     v0.4s, v3.4s, v0.4s
        addv    s0, v0.4s
        fmov    w8, s0
        b.eq    .LBB1_6
        cbz     x11, .LBB1_4
.LBB1_14:
        movi    v0.2d, #0000000000000000
        mov     x11, x10
        and     x10, x9, #0xfffffffc
        mov     v0.s[0], w8
        sub     x8, x11, x10
        add     w11, w1, w11
.LBB1_15:
        ubfiz   x12, x11, #2, #32
        adds    x8, x8, #4
        add     w11, w11, #4
        ldr     q1, [x0, x12]
        add     v0.4s, v1.4s, v0.4s
        b.ne    .LBB1_15
        addv    s0, v0.4s
        cmp     x10, x9
        fmov    w8, s0
        b.ne    .LBB1_4
        b       .LBB1_6
