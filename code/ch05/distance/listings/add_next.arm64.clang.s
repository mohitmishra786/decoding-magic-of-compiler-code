// Clang 23.1.8, arm64
// clang -std=c17 -O3 -S c/distance.c
add_next:
        cmp     w1, #2
        b.lt    .LBB2_9
        ldr     w10, [x0]
        cmp     w1, #9
        sub     w8, w1, #1
        b.hs    .LBB2_3
        mov     x9, xzr
        b       .LBB2_7
.LBB2_3:
        dup     v0.4s, w10
        and     x9, x8, #0x7ffffff8
        add     x10, x0, #20
        and     x11, x8, #0x7ffffff8
.LBB2_4:
        mov     v2.16b, v0.16b
        ldp     q1, q0, [x10, #-16]
        subs    x11, x11, #8
        ext     v2.16b, v2.16b, v1.16b, #12
        ext     v3.16b, v1.16b, v0.16b, #12
        add     v1.4s, v2.4s, v1.4s
        add     v2.4s, v3.4s, v0.4s
        stur    q1, [x10, #-20]
        stur    q2, [x10, #-4]
        add     x10, x10, #32
        b.ne    .LBB2_4
        cmp     x9, x8
        b.eq    .LBB2_9
        mov     w10, v0.s[3]
.LBB2_7:
        add     x11, x0, x9, lsl #2
        sub     x8, x8, x9
        add     x11, x11, #4
.LBB2_8:
        mov     w9, w10
        ldr     w10, [x11]
        subs    x8, x8, #1
        add     w9, w9, w10
        stur    w9, [x11, #-4]
        add     x11, x11, #4
        b.ne    .LBB2_8
.LBB2_9:
        ret
