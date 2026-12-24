// Clang 23.1.8, arm64
// clang++ -std=c++20 -O2 -S cpp/closed.cc
total_squares:
        cmp     w1, #1
        b.lt    .LBB2_3
        cmp     w1, #4
        mov     w9, w1
        b.hs    .LBB2_4
        mov     x10, xzr
        mov     w8, wzr
        b       .LBB2_13
.LBB2_3:
        mov     w8, wzr
        mov     w0, w8
        ret
.LBB2_4:
        cmp     w1, #16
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
        add     x8, x0, #32
        and     x12, x9, #0x7ffffff0
.LBB2_7:
        ldp     q4, q5, [x8, #-32]
        subs    x12, x12, #16
        ldp     q6, q7, [x8], #64
        mla     v0.4s, v4.4s, v4.4s
        mla     v1.4s, v5.4s, v5.4s
        mla     v2.4s, v6.4s, v6.4s
        mla     v3.4s, v7.4s, v7.4s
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
        and     x10, x9, #0x7ffffffc
        mov     v0.s[0], w8
        add     x8, x0, x11, lsl #2
        sub     x11, x11, x10
.LBB2_11:
        ldr     q1, [x8], #16
        adds    x11, x11, #4
        mla     v0.4s, v1.4s, v1.4s
        b.ne    .LBB2_11
        addv    s0, v0.4s
        cmp     x10, x9
        fmov    w8, s0
        b.eq    .LBB2_15
.LBB2_13:
        add     x11, x0, x10, lsl #2
        sub     x9, x9, x10
.LBB2_14:
        ldr     w10, [x11], #4
        subs    x9, x9, #1
        madd    w8, w10, w10, w8
        b.ne    .LBB2_14
.LBB2_15:
        mov     w0, w8
        ret
