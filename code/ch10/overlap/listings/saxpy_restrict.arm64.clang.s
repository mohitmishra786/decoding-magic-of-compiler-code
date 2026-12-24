// Clang 23.1.8, arm64
// clang -std=c17 -O3 -S c/saxpy.c
saxpy_restrict:
        cmp     w2, #1
        b.lt    .LBB1_8
        cmp     w2, #8
        mov     w8, w2
        b.hs    .LBB1_3
        mov     x9, xzr
        b       .LBB1_6
.LBB1_3:
        and     x9, x8, #0x7ffffff8
        add     x10, x0, #16
        add     x11, x1, #16
        and     x12, x8, #0x7ffffff8
.LBB1_4:
        ldp     q1, q4, [x10, #-16]
        subs    x12, x12, #8
        ldp     q2, q3, [x11, #-16]
        add     x11, x11, #32
        fmla    v1.4s, v2.4s, v0.s[0]
        fmla    v4.4s, v3.4s, v0.s[0]
        stp     q1, q4, [x10, #-16]
        add     x10, x10, #32
        b.ne    .LBB1_4
        cmp     x9, x8
        b.eq    .LBB1_8
.LBB1_6:
        lsl     x11, x9, #2
        sub     x8, x8, x9
        add     x10, x0, x11
        add     x11, x1, x11
.LBB1_7:
        ldr     s1, [x11], #4
        ldr     s2, [x10]
        subs    x8, x8, #1
        fmadd   s1, s0, s1, s2
        str     s1, [x10], #4
        b.ne    .LBB1_7
.LBB1_8:
        ret
