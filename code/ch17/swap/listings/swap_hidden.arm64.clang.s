// Clang 23.1.8, arm64
// clang -std=c17 -O2 -S c/swap.c
swap_hidden:
        sbfx    w8, w0, #0, #1
        cbz     x3, .LBB1_6
        cmp     x3, #4
        b.lo    .LBB1_3
        lsl     x9, x3, #2
        add     x10, x1, x9
        add     x9, x2, x9
        cmp     x2, x10
        ccmp    x1, x9, #2, lo
        b.hs    .LBB1_7
.LBB1_3:
        mov     x9, xzr
.LBB1_4:
        lsl     x11, x9, #2
        sub     x9, x3, x9
        add     x10, x2, x11
        add     x11, x1, x11
.LBB1_5:
        ldr     w12, [x11]
        ldr     w13, [x10]
        subs    x9, x9, #1
        eor     w13, w13, w12
        and     w13, w13, w8
        eor     w12, w13, w12
        str     w12, [x11], #4
        ldr     w12, [x10]
        eor     w12, w12, w13
        str     w12, [x10], #4
        b.ne    .LBB1_5
.LBB1_6:
        ret
.LBB1_7:
        dup     v0.4s, w8
        and     x9, x3, #0xfffffffffffffffc
        mov     x10, x1
        mov     x11, x2
        and     x12, x3, #0xfffffffffffffffc
.LBB1_8:
        ldr     q1, [x10]
        ldr     q2, [x11]
        subs    x12, x12, #4
        eor     v3.16b, v2.16b, v1.16b
        and     v3.16b, v3.16b, v0.16b
        eor     v1.16b, v3.16b, v1.16b
        eor     v2.16b, v2.16b, v3.16b
        str     q1, [x10], #16
        str     q2, [x11], #16
        b.ne    .LBB1_8
        cmp     x3, x9
        b.eq    .LBB1_6
        b       .LBB1_4
