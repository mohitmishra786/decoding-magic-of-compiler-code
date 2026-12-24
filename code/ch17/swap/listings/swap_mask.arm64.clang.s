// Clang 23.1.8, arm64
// clang -std=c17 -O2 -S c/swap.c
swap_mask:
        cbz     x3, .LBB0_6
        cmp     x3, #4
        b.lo    .LBB0_3
        lsl     x8, x3, #2
        add     x9, x1, x8
        add     x8, x2, x8
        cmp     x2, x9
        ccmp    x1, x8, #2, lo
        b.hs    .LBB0_7
.LBB0_3:
        mov     x8, xzr
.LBB0_4:
        lsl     x11, x8, #2
        sbfx    w9, w0, #0, #1
        sub     x8, x3, x8
        add     x10, x2, x11
        add     x11, x1, x11
.LBB0_5:
        ldr     w12, [x11]
        ldr     w13, [x10]
        subs    x8, x8, #1
        eor     w13, w13, w12
        and     w13, w9, w13
        eor     w12, w13, w12
        str     w12, [x11], #4
        ldr     w12, [x10]
        eor     w12, w12, w13
        str     w12, [x10], #4
        b.ne    .LBB0_5
.LBB0_6:
        ret
.LBB0_7:
        movi    d0, #0000000000000000
        and     x8, x3, #0xfffffffffffffffc
        mov     x9, x1
        mov     x10, x2
        and     x11, x3, #0xfffffffffffffffc
.LBB0_8:
        and     w12, w0, #0x1
        ldr     q2, [x9]
        ldr     q3, [x10]
        fmov    s1, w12
        subs    x11, x11, #4
        eor     v4.16b, v3.16b, v2.16b
        cmeq    v1.4s, v1.4s, v0.4s
        mvn     v1.16b, v1.16b
        dup     v1.4s, v1.s[0]
        and     v1.16b, v1.16b, v4.16b
        eor     v2.16b, v1.16b, v2.16b
        eor     v1.16b, v3.16b, v1.16b
        str     q2, [x9], #16
        str     q1, [x10], #16
        b.ne    .LBB0_8
        cmp     x3, x8
        b.eq    .LBB0_6
        b       .LBB0_4
