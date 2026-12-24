// Clang 23.1.8, arm64
// clang -std=c17 -O3 -S c/attributes.c
sum_of_eights:
        cmp     x1, #16
        b.hs    .LBB3_2
        mov     x9, xzr
        mov     w8, wzr
        b       .LBB3_7
.LBB3_2:
        movi    v0.2d, #0000000000000000
        movi    v1.2d, #0000000000000000
        and     x9, x1, #0xfffffffffffffff0
        movi    v2.2d, #0000000000000000
        movi    v3.2d, #0000000000000000
        add     x8, x0, #32
        and     x10, x1, #0xfffffffffffffff0
.LBB3_3:
        ldp     q4, q5, [x8, #-32]
        subs    x10, x10, #16
        ldp     q6, q7, [x8], #64
        add     v0.4s, v4.4s, v0.4s
        add     v1.4s, v5.4s, v1.4s
        add     v2.4s, v6.4s, v2.4s
        add     v3.4s, v7.4s, v3.4s
        b.ne    .LBB3_3
        add     v0.4s, v1.4s, v0.4s
        subs    x10, x1, x9
        add     v0.4s, v2.4s, v0.4s
        add     v0.4s, v3.4s, v0.4s
        addv    s0, v0.4s
        fmov    w8, s0
        b.ne    .LBB3_6
.LBB3_5:
        mov     w0, w8
        ret
.LBB3_6:
        tbz     w1, #3, .LBB3_10
.LBB3_7:
        movi    v0.2d, #0000000000000000
        mov     v0.s[0], w8
        add     x8, x0, x9, lsl #2
        sub     x9, x1, x9
.LBB3_8:
        ldr     q1, [x8], #16
        subs    x9, x9, #4
        add     v0.4s, v1.4s, v0.4s
        b.ne    .LBB3_8
        addv    s0, v0.4s
        fmov    w0, s0
        ret
.LBB3_10:
        lsr     x9, x1, #4
        add     x9, x0, x9, lsl #6
.LBB3_11:
        ldr     w11, [x9], #4
        subs    x10, x10, #1
        add     w8, w11, w8
        b.ne    .LBB3_11
        b       .LBB3_5
