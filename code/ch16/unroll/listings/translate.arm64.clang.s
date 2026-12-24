// Clang 23.1.8, arm64
// clang -std=c17 -O2 -S c/unroll.c
translate:
        cbz     x2, .LBB0_8
        cmp     x2, #4
        b.hs    .LBB0_3
        mov     x8, xzr
        b       .LBB0_6
.LBB0_3:
        and     x8, x2, #0xfffffffffffffffc
        add     x9, x0, #1
        add     x10, x1, #1
        and     x11, x2, #0xfffffffffffffffc
.LBB0_4:
        ldurb   w12, [x10, #-1]
        ldrb    w13, [x10]
        subs    x11, x11, #4
        ldrb    w14, [x10, #1]
        ldrb    w15, [x10, #2]
        add     x10, x10, #4
        ldrb    w12, [x3, x12]
        ldrb    w13, [x3, x13]
        ldrb    w14, [x3, x14]
        sturb   w12, [x9, #-1]
        ldrb    w12, [x3, x15]
        strb    w13, [x9]
        strb    w14, [x9, #1]
        strb    w12, [x9, #2]
        add     x9, x9, #4
        b.ne    .LBB0_4
        cmp     x2, x8
        b.eq    .LBB0_8
.LBB0_6:
        sub     x9, x2, x8
        add     x10, x0, x8
        add     x8, x1, x8
.LBB0_7:
        ldrb    w11, [x8], #1
        subs    x9, x9, #1
        ldrb    w11, [x3, x11]
        strb    w11, [x10], #1
        b.ne    .LBB0_7
.LBB0_8:
        ret
