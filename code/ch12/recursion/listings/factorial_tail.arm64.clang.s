// Clang 23.1.8, arm64
// clang -std=c17 -O2 -S c/recursion.c
factorial_tail:
        cbz     w0, .LBB1_13
        cmp     w0, #4
        b.hs    .LBB1_3
        mov     w8, w0
        b       .LBB1_12
.LBB1_3:
        cmp     w0, #16
        adrp    x9, .LCPI1_0
        b.hs    .LBB1_5
        mov     w10, wzr
        mov     w8, w0
        b       .LBB1_9
.LBB1_5:
        movi    v0.4s, #1
        dup     v2.4s, w0
        ldr     q3, [x9, :lo12:.LCPI1_0]
        movi    v1.4s, #1
        movi    v4.4s, #1
        and     w11, w0, #0xc
        movi    v5.4s, #1
        mvni    v6.4s, #7
        and     w10, w0, #0xfffffff0
        add     v2.4s, v2.4s, v3.4s
        mvni    v3.4s, #3
        and     w8, w0, #0xf
        mov     v0.s[0], w1
        mvni    v7.4s, #11
        and     w12, w0, #0xfffffff0
        mvni    v16.4s, #15
.LBB1_6:
        add     v17.4s, v2.4s, v3.4s
        add     v18.4s, v2.4s, v6.4s
        subs    w12, w12, #16
        add     v19.4s, v2.4s, v7.4s
        mul     v0.4s, v0.4s, v2.4s
        add     v2.4s, v2.4s, v16.4s
        mul     v1.4s, v1.4s, v17.4s
        mul     v4.4s, v4.4s, v18.4s
        mul     v5.4s, v5.4s, v19.4s
        b.ne    .LBB1_6
        mul     v0.4s, v1.4s, v0.4s
        cmp     w0, w10
        mul     v0.4s, v4.4s, v0.4s
        mul     v0.4s, v5.4s, v0.4s
        mov     d1, v0.d[1]
        mul     v0.2s, v0.2s, v1.2s
        mul     v0.2s, v0.2s, v0.s[1]
        fmov    w1, s0
        b.eq    .LBB1_13
        cbz     w11, .LBB1_12
.LBB1_9:
        movi    v0.4s, #1
        dup     v1.4s, w8
        ldr     q2, [x9, :lo12:.LCPI1_0]
        and     w9, w0, #0xfffffffc
        and     w8, w0, #0x3
        sub     w10, w10, w9
        add     v1.4s, v1.4s, v2.4s
        mvni    v2.4s, #3
        mov     v0.s[0], w1
.LBB1_10:
        mul     v0.4s, v0.4s, v1.4s
        add     v1.4s, v1.4s, v2.4s
        adds    w10, w10, #4
        b.ne    .LBB1_10
        mov     d1, v0.d[1]
        cmp     w0, w9
        mul     v0.2s, v0.2s, v1.2s
        mul     v0.2s, v0.2s, v0.s[1]
        fmov    w1, s0
        b.eq    .LBB1_13
.LBB1_12:
        mul     w1, w1, w8
        subs    w8, w8, #1
        b.ne    .LBB1_12
.LBB1_13:
        mov     w0, w1
        ret
.LCPI1_0:
        .word   0
        .word   4294967295
        .word   4294967294
        .word   4294967293
