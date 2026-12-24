// Clang 23.1.8, arm64
// clang -std=c17 -O3 -S c/saxpy.c
sum_of_seven:
        cmp     w1, #1
        b.lt    .LBB2_6
        ldp     x8, x9, [x0, #16]
        cmp     w1, #12
        ldp     x10, x11, [x0, #32]
        mov     w12, w1
        ldp     x14, x15, [x0, #48]
        ldp     x16, x13, [x0]
        b.lo    .LBB2_3
        sub     x17, x13, x16
        sub     x18, x8, x16
        sub     x0, x9, x16
        cmn     x17, #32
        mov     x17, #-32
        ccmp    x18, x17, #2, ls
        sub     x18, x10, x16
        ccmp    x0, x17, #2, ls
        sub     x0, x11, x16
        ccmp    x18, x17, #2, ls
        sub     x18, x14, x16
        ccmp    x0, x17, #2, ls
        sub     x0, x15, x16
        ccmp    x18, x17, #2, ls
        ccmp    x0, x17, #2, ls
        b.ls    .LBB2_7
.LBB2_3:
        mov     x17, xzr
.LBB2_4:
        lsl     x0, x17, #2
        mov     x18, xzr
        sub     x12, x12, x17
        add     x16, x16, x0
        add     x15, x15, x0
        add     x14, x14, x0
        add     x11, x11, x0
        add     x10, x10, x0
        add     x9, x9, x0
        add     x8, x8, x0
        add     x13, x13, x0
.LBB2_5:
        ldr     s0, [x13, x18, lsl #2]
        ldr     s1, [x8, x18, lsl #2]
        fadd    s0, s0, s1
        ldr     s1, [x9, x18, lsl #2]
        fadd    s0, s0, s1
        ldr     s1, [x10, x18, lsl #2]
        fadd    s0, s0, s1
        ldr     s1, [x11, x18, lsl #2]
        fadd    s0, s0, s1
        ldr     s1, [x14, x18, lsl #2]
        fadd    s0, s0, s1
        ldr     s1, [x15, x18, lsl #2]
        fadd    s0, s0, s1
        str     s0, [x16, x18, lsl #2]
        add     x18, x18, #1
        cmp     x12, x18
        b.ne    .LBB2_5
.LBB2_6:
        ret
.LBB2_7:
        and     x17, x12, #0x7ffffff8
        add     x18, x13, #16
        add     x0, x16, #16
        add     x1, x8, #16
        add     x2, x15, #16
        add     x3, x9, #16
        add     x4, x14, #16
        add     x5, x10, #16
        add     x6, x11, #16
        and     x7, x12, #0x7ffffff8
.LBB2_8:
        ldp     q0, q3, [x1, #-16]
        subs    x7, x7, #8
        ldp     q1, q2, [x18, #-16]
        add     x18, x18, #32
        add     x1, x1, #32
        fadd    v0.4s, v1.4s, v0.4s
        fadd    v1.4s, v2.4s, v3.4s
        ldp     q2, q3, [x3, #-16]
        add     x3, x3, #32
        fadd    v0.4s, v0.4s, v2.4s
        fadd    v1.4s, v1.4s, v3.4s
        ldp     q2, q3, [x5, #-16]
        add     x5, x5, #32
        fadd    v0.4s, v0.4s, v2.4s
        fadd    v1.4s, v1.4s, v3.4s
        ldp     q2, q3, [x6, #-16]
        add     x6, x6, #32
        fadd    v0.4s, v0.4s, v2.4s
        fadd    v1.4s, v1.4s, v3.4s
        ldp     q2, q3, [x4, #-16]
        add     x4, x4, #32
        fadd    v0.4s, v0.4s, v2.4s
        fadd    v1.4s, v1.4s, v3.4s
        ldp     q2, q3, [x2, #-16]
        add     x2, x2, #32
        fadd    v0.4s, v0.4s, v2.4s
        fadd    v1.4s, v1.4s, v3.4s
        stp     q0, q1, [x0, #-16]
        add     x0, x0, #32
        b.ne    .LBB2_8
        cmp     x17, x12
        b.eq    .LBB2_6
        b       .LBB2_4
