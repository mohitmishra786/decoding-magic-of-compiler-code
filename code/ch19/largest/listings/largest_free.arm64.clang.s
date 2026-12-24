// Clang 23.1.8, arm64
// clang -std=c17 -O3 -ffinite-math-only -fno-signed-zeros -S \
//   c/largest.c
largest:
        ldr     s0, [x0]
        cmp     x1, #2
        b.lo    .LBB0_14
        cmp     x1, #5
        b.hs    .LBB0_3
        mov     w9, #1
        b       .LBB0_12
.LBB0_3:
        cmp     x1, #17
        sub     x8, x1, #1
        b.hs    .LBB0_5
        mov     x10, xzr
        b       .LBB0_9
.LBB0_5:
        dup     v0.4s, v0.s[0]
        and     x10, x8, #0xfffffffffffffff0
        and     x11, x8, #0xc
        orr     x9, x10, #0x1
        add     x12, x0, #36
        and     x13, x8, #0xfffffffffffffff0
        mov     v1.16b, v0.16b
        mov     v2.16b, v0.16b
        mov     v3.16b, v0.16b
.LBB0_6:
        ldp     q4, q5, [x12, #-32]
        subs    x13, x13, #16
        ldp     q6, q7, [x12], #64
        fmaxnm  v0.4s, v4.4s, v0.4s
        fmaxnm  v1.4s, v5.4s, v1.4s
        fmaxnm  v2.4s, v6.4s, v2.4s
        fmaxnm  v3.4s, v7.4s, v3.4s
        b.ne    .LBB0_6
        fmaxnm  v0.4s, v0.4s, v1.4s
        cmp     x8, x10
        fmaxnm  v0.4s, v0.4s, v2.4s
        fmaxnm  v0.4s, v0.4s, v3.4s
        fmaxnmv s0, v0.4s
        b.eq    .LBB0_14
        cbz     x11, .LBB0_12
.LBB0_9:
        dup     v0.4s, v0.s[0]
        add     x12, x0, x10, lsl #2
        and     x11, x8, #0xfffffffffffffffc
        orr     x9, x11, #0x1
        sub     x10, x10, x11
        add     x12, x12, #4
.LBB0_10:
        ldr     q1, [x12], #16
        adds    x10, x10, #4
        fmaxnm  v0.4s, v1.4s, v0.4s
        b.ne    .LBB0_10
        fmaxnmv s0, v0.4s
        cmp     x8, x11
        b.eq    .LBB0_14
.LBB0_12:
        add     x8, x0, x9, lsl #2
        sub     x9, x1, x9
.LBB0_13:
        ldr     s1, [x8], #4
        subs    x9, x9, #1
        fmaxnm  s0, s1, s0
        b.ne    .LBB0_13
.LBB0_14:
        ret
