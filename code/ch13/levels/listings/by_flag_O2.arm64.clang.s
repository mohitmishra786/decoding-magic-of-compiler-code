// Clang 23.1.8, arm64
// clang -std=c17 -O2 -S c/levels.c
by_flag:
        cmp     w2, #1
        b.lt    .LBB2_8
        cmp     w2, #8
        mov     w8, w2
        b.hs    .LBB2_3
        mov     x9, xzr
        b       .LBB2_6
.LBB2_3:
        movi    d0, #0000000000000000
        fmov    s1, w3
        and     x9, x8, #0x7ffffff8
        add     x10, x0, #16
        add     x11, x1, #16
        and     x12, x8, #0x7ffffff8
        cmeq    v0.4s, v1.4s, v0.4s
        dup     v0.4s, v0.s[0]
.LBB2_4:
        ldp     q1, q2, [x11, #-16]
        subs    x12, x12, #8
        add     x11, x11, #32
        neg     v3.4s, v1.4s
        neg     v4.4s, v2.4s
        bif     v1.16b, v3.16b, v0.16b
        bif     v2.16b, v4.16b, v0.16b
        ldp     q3, q4, [x10, #-16]
        add     v1.4s, v3.4s, v1.4s
        add     v2.4s, v4.4s, v2.4s
        stp     q1, q2, [x10, #-16]
        add     x10, x10, #32
        b.ne    .LBB2_4
        cmp     x9, x8
        b.eq    .LBB2_8
.LBB2_6:
        lsl     x11, x9, #2
        sub     x8, x8, x9
        add     x10, x0, x11
        add     x11, x1, x11
.LBB2_7:
        ldr     w9, [x11], #4
        ldr     w12, [x10]
        cmp     w3, #0
        cneg    w9, w9, ne
        subs    x8, x8, #1
        add     w9, w12, w9
        str     w9, [x10], #4
        b.ne    .LBB2_7
.LBB2_8:
        ret
