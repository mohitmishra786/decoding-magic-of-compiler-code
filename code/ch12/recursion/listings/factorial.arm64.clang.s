// Clang 23.1.8, arm64
// clang -std=c17 -O2 -S c/recursion.c
factorial:
        cbz     w0, .LBB0_3
        cmp     w0, #4
        b.hs    .LBB0_4
        mov     w8, #1
        mov     w9, w0
        b       .LBB0_13
.LBB0_3:
        mov     w0, #1
        ret
.LBB0_4:
        cmp     w0, #16
        adrp    x10, .LCPI0_0
        b.hs    .LBB0_6
        mov     w11, wzr
        mov     w8, #1
        mov     w9, w0
        b       .LBB0_10
.LBB0_6:
        dup     v5.4s, w0
        ldr     q6, [x10, :lo12:.LCPI0_0]
        movi    v0.4s, #1
        movi    v2.4s, #1
        movi    v3.4s, #1
        and     w12, w0, #0xc
        movi    v4.4s, #1
        mvni    v1.4s, #3
        and     w11, w0, #0xfffffff0
        add     v5.4s, v5.4s, v6.4s
        mvni    v6.4s, #7
        and     w9, w0, #0xf
        mvni    v7.4s, #11
        mvni    v16.4s, #15
        and     w8, w0, #0xfffffff0
.LBB0_7:
        add     v17.4s, v5.4s, v1.4s
        add     v18.4s, v5.4s, v6.4s
        subs    w8, w8, #16
        add     v19.4s, v5.4s, v7.4s
        mul     v0.4s, v5.4s, v0.4s
        add     v5.4s, v5.4s, v16.4s
        mul     v2.4s, v17.4s, v2.4s
        mul     v3.4s, v18.4s, v3.4s
        mul     v4.4s, v19.4s, v4.4s
        b.ne    .LBB0_7
        mul     v0.4s, v2.4s, v0.4s
        cmp     w0, w11
        mul     v0.4s, v3.4s, v0.4s
        mul     v0.4s, v4.4s, v0.4s
        mov     d1, v0.d[1]
        mul     v0.2s, v0.2s, v1.2s
        mul     v0.2s, v0.2s, v0.s[1]
        fmov    w8, s0
        b.eq    .LBB0_14
        cbz     w12, .LBB0_13
.LBB0_10:
        movi    v0.4s, #1
        dup     v1.4s, w9
        ldr     q2, [x10, :lo12:.LCPI0_0]
        and     w9, w0, #0x3
        add     v1.4s, v1.4s, v2.4s
        mvni    v2.4s, #3
        mov     v0.s[0], w8
        and     w8, w0, #0xfffffffc
        sub     w10, w11, w8
.LBB0_11:
        mul     v0.4s, v1.4s, v0.4s
        add     v1.4s, v1.4s, v2.4s
        adds    w10, w10, #4
        b.ne    .LBB0_11
        mov     d1, v0.d[1]
        cmp     w0, w8
        mul     v0.2s, v0.2s, v1.2s
        mul     v0.2s, v0.2s, v0.s[1]
        fmov    w8, s0
        b.eq    .LBB0_14
.LBB0_13:
        mul     w8, w9, w8
        subs    w9, w9, #1
        b.ne    .LBB0_13
.LBB0_14:
        mov     w0, w8
        ret
.LCPI0_0:
        .word   0
        .word   4294967295
        .word   4294967294
        .word   4294967293
