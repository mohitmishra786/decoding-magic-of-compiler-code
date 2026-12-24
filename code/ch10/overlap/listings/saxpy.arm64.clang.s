// Clang 23.1.8, arm64
// clang -std=c17 -O3 -S c/saxpy.c
saxpy:
        cmp     w2, #1
        b.lt    .LBB0_6
        cmp     w2, #8
        mov     w8, w2
        b.lo    .LBB0_3
        lsl     x9, x8, #2
        add     x10, x0, x9
        add     x9, x1, x9
        cmp     x1, x10
        ccmp    x0, x9, #2, lo
        b.hs    .LBB0_7
.LBB0_3:
        mov     x9, xzr
.LBB0_4:
        lsl     x11, x9, #2
        sub     x8, x8, x9
        add     x10, x0, x11
        add     x11, x1, x11
.LBB0_5:
        ldr     s1, [x11], #4
        ldr     s2, [x10]
        subs    x8, x8, #1
        fmadd   s1, s0, s1, s2
        str     s1, [x10], #4
        b.ne    .LBB0_5
.LBB0_6:
        ret
.LBB0_7:
        and     x9, x8, #0x7ffffff8
        add     x10, x0, #16
        add     x11, x1, #16
        and     x12, x8, #0x7ffffff8
.LBB0_8:
        ldp     q1, q4, [x10, #-16]
        subs    x12, x12, #8
        ldp     q2, q3, [x11, #-16]
        add     x11, x11, #32
        fmla    v1.4s, v2.4s, v0.s[0]
        fmla    v4.4s, v3.4s, v0.s[0]
        stp     q1, q4, [x10, #-16]
        add     x10, x10, #32
        b.ne    .LBB0_8
        cmp     x9, x8
        b.eq    .LBB0_6
        b       .LBB0_4
