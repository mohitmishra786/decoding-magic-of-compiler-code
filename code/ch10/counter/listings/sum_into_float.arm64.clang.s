// Clang 23.1.8, arm64
// clang -std=c17 -O2 -S c/counter.c
sum_into_float:
        cmp     w2, #1
        b.lt    .LBB1_9
        ldr     s0, [x0]
        cmp     w2, #8
        mov     w8, w2
        b.hs    .LBB1_3
        mov     x9, xzr
        b       .LBB1_6
.LBB1_3:
        movi    v1.4h, #1
        and     x9, x8, #0x7ffffff8
        add     x10, x1, #16
        and     x11, x8, #0x7ffffff8
.LBB1_4:
        ldp     q2, q3, [x10, #-16]
        subs    x11, x11, #8
        add     x10, x10, #32
        cmgt    v2.4s, v2.4s, #0
        cmgt    v3.4s, v3.4s, #0
        xtn     v2.4h, v2.4s
        xtn     v3.4h, v3.4s
        and     v2.8b, v2.8b, v1.8b
        and     v3.8b, v3.8b, v1.8b
        ushll   v2.4s, v2.4h, #0
        ushll   v3.4s, v3.4h, #0
        ucvtf   v2.4s, v2.4s
        ucvtf   v3.4s, v3.4s
        mov     s4, v2.s[1]
        fadd    s0, s0, s2
        mov     s5, v2.s[2]
        mov     s2, v2.s[3]
        fadd    s0, s0, s4
        mov     s4, v3.s[2]
        fadd    s0, s0, s5
        fadd    s0, s0, s2
        mov     s2, v3.s[1]
        fadd    s0, s0, s3
        fadd    s0, s0, s2
        mov     s2, v3.s[3]
        fadd    s0, s0, s4
        fadd    s0, s0, s2
        b.ne    .LBB1_4
        cmp     x9, x8
        b.eq    .LBB1_8
.LBB1_6:
        movi    d1, #0000000000000000
        fmov    s2, #1.00000000
        add     x10, x1, x9, lsl #2
        sub     x8, x8, x9
.LBB1_7:
        ldr     w9, [x10], #4
        cmp     w9, #0
        fcsel   s3, s2, s1, gt
        subs    x8, x8, #1
        fadd    s0, s0, s3
        b.ne    .LBB1_7
.LBB1_8:
        str     s0, [x0]
.LBB1_9:
        ret
