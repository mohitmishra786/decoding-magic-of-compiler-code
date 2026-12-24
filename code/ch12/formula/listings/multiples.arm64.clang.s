// Clang 23.1.8, arm64
// clang -std=c17 -O2 -S c/formula.c
multiples:
        cbz     w0, .LBB1_3
        cmp     w0, #4
        b.hs    .LBB1_4
        mov     w9, wzr
        mov     w8, wzr
        b       .LBB1_7
.LBB1_3:
        mov     w0, wzr
        ret
.LBB1_4:
        movi    v0.2d, #0000000000000000
        mov     w8, wzr
        and     w9, w0, #0xfffffffc
.LBB1_5:
        add     w12, w8, #1
        udiv    w14, w8, w1
        add     w10, w8, #2
        add     w15, w8, #3
        udiv    w13, w12, w1
        udiv    w11, w10, w1
        msub    w12, w13, w1, w12
        msub    w13, w14, w1, w8
        add     w8, w8, #4
        cmp     w9, w8
        fmov    s1, w12
        mov     v1.s[1], w13
        udiv    w14, w15, w1
        msub    w10, w11, w1, w10
        mov     v1.s[2], w10
        msub    w10, w14, w1, w15
        mov     v1.s[3], w10
        cmeq    v1.4s, v1.4s, #0
        sub     v0.4s, v0.4s, v1.4s
        b.ne    .LBB1_5
        addv    s0, v0.4s
        cmp     w0, w9
        fmov    w8, s0
        b.eq    .LBB1_8
.LBB1_7:
        udiv    w10, w9, w1
        msub    w10, w10, w1, w9
        add     w9, w9, #1
        cmp     w10, #0
        cinc    w8, w8, eq
        cmp     w0, w9
        b.ne    .LBB1_7
.LBB1_8:
        mov     w0, w8
        ret
