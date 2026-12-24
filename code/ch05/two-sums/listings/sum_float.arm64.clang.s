// Clang 23.1.8, arm64
// clang -std=c17 -O3 -S c/sum.c
sum_float:
        cmp     w1, #1
        b.lt    .LBB1_3
        movi    d0, #0000000000000000
        cmp     w1, #8
        mov     w8, w1
        b.hs    .LBB1_4
        mov     x9, xzr
        b       .LBB1_7
.LBB1_3:
        movi    d0, #0000000000000000
        ret
.LBB1_4:
        and     x9, x8, #0x7ffffff8
        add     x10, x0, #16
        and     x11, x8, #0x7ffffff8
.LBB1_5:
        ldp     q1, q2, [x10, #-16]
        subs    x11, x11, #8
        add     x10, x10, #32
        mov     s3, v1.s[1]
        fadd    s0, s0, s1
        mov     s4, v1.s[2]
        mov     s1, v1.s[3]
        fadd    s0, s0, s3
        mov     s3, v2.s[2]
        fadd    s0, s0, s4
        fadd    s0, s0, s1
        mov     s1, v2.s[1]
        fadd    s0, s0, s2
        fadd    s0, s0, s1
        mov     s1, v2.s[3]
        fadd    s0, s0, s3
        fadd    s0, s0, s1
        b.ne    .LBB1_5
        cmp     x9, x8
        b.eq    .LBB1_9
.LBB1_7:
        add     x10, x0, x9, lsl #2
        sub     x8, x8, x9
.LBB1_8:
        ldr     s1, [x10], #4
        subs    x8, x8, #1
        fadd    s0, s0, s1
        b.ne    .LBB1_8
.LBB1_9:
        ret
