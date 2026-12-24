// Clang 23.1.8, arm64
// clang -std=c17 -O3 -S c/particles.c
move_arrays:
        cmp     w1, #1
        b.lt    .LBB1_7
        ldr     x9, [x0]
        ldr     x8, [x0, #24]
        cmp     w1, #8
        mov     w10, w1
        b.lo    .LBB1_4
        lsl     x11, x10, #2
        add     x12, x8, x11
        cmp     x9, x12
        b.hs    .LBB1_8
        add     x11, x9, x11
        cmp     x8, x11
        b.hs    .LBB1_8
.LBB1_4:
        mov     x11, xzr
.LBB1_5:
        lsl     x12, x11, #2
        sub     x10, x10, x11
        add     x9, x9, x12
        add     x8, x8, x12
.LBB1_6:
        ldr     s1, [x8], #4
        ldr     s2, [x9]
        subs    x10, x10, #1
        fmadd   s1, s1, s0, s2
        str     s1, [x9], #4
        b.ne    .LBB1_6
.LBB1_7:
        ret
.LBB1_8:
        and     x11, x10, #0x7ffffff8
        add     x12, x9, #16
        add     x13, x8, #16
        and     x14, x10, #0x7ffffff8
.LBB1_9:
        ldp     q1, q4, [x12, #-16]
        subs    x14, x14, #8
        ldp     q2, q3, [x13, #-16]
        add     x13, x13, #32
        fmla    v1.4s, v2.4s, v0.s[0]
        fmla    v4.4s, v3.4s, v0.s[0]
        stp     q1, q4, [x12, #-16]
        add     x12, x12, #32
        b.ne    .LBB1_9
        cmp     x11, x10
        b.eq    .LBB1_7
        b       .LBB1_5
