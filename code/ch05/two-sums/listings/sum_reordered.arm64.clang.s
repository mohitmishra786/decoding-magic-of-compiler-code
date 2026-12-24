// Clang 23.1.8, arm64
// clang -std=c17 -O3 -fopenmp-simd -S c/sum.c
sum_reordered:
        cmp     w1, #1
        b.lt    .LBB2_3
        cmp     w1, #4
        mov     w8, w1
        b.hs    .LBB2_4
        movi    d0, #0000000000000000
        mov     x9, xzr
        b       .LBB2_13
.LBB2_3:
        movi    d0, #0000000000000000
        ret
.LBB2_4:
        cmp     w1, #16
        b.hs    .LBB2_6
        movi    d0, #0000000000000000
        mov     x9, xzr
        b       .LBB2_10
.LBB2_6:
        movi    v0.4s, #128, lsl #24
        movi    v1.4s, #128, lsl #24
        adrp    x9, .LCPI2_0
        movi    v2.4s, #128, lsl #24
        ldr     q3, [x9, :lo12:.LCPI2_0]
        and     x10, x8, #0xc
        and     x9, x8, #0x7ffffff0
        add     x11, x0, #32
        and     x12, x8, #0x7ffffff0
.LBB2_7:
        ldp     q4, q5, [x11, #-32]
        subs    x12, x12, #16
        ldp     q6, q7, [x11], #64
        fadd    v3.4s, v3.4s, v4.4s
        fadd    v0.4s, v0.4s, v5.4s
        fadd    v1.4s, v1.4s, v6.4s
        fadd    v2.4s, v2.4s, v7.4s
        b.ne    .LBB2_7
        fadd    v0.4s, v0.4s, v3.4s
        cmp     x9, x8
        fadd    v0.4s, v1.4s, v0.4s
        fadd    v0.4s, v2.4s, v0.4s
        mov     s1, v0.s[2]
        faddp   s2, v0.2s
        mov     s0, v0.s[3]
        fadd    s1, s2, s1
        fadd    s0, s1, s0
        b.eq    .LBB2_15
        cbz     x10, .LBB2_13
.LBB2_10:
        movi    v1.4s, #128, lsl #24
        mov     x11, x9
        and     x9, x8, #0x7ffffffc
        add     x10, x0, x11, lsl #2
        sub     x11, x11, x9
        mov     v1.s[0], v0.s[0]
.LBB2_11:
        ldr     q0, [x10], #16
        adds    x11, x11, #4
        fadd    v1.4s, v1.4s, v0.4s
        b.ne    .LBB2_11
        mov     s0, v1.s[2]
        faddp   s2, v1.2s
        cmp     x9, x8
        mov     s1, v1.s[3]
        fadd    s0, s2, s0
        fadd    s0, s0, s1
        b.eq    .LBB2_15
.LBB2_13:
        add     x10, x0, x9, lsl #2
        sub     x8, x8, x9
.LBB2_14:
        ldr     s1, [x10], #4
        subs    x8, x8, #1
        fadd    s0, s0, s1
        b.ne    .LBB2_14
.LBB2_15:
        movi    d1, #0000000000000000
        fadd    s0, s0, s1
        ret
.LCPI2_0:
        .word   0x00000000
        .word   0x80000000
        .word   0x80000000
        .word   0x80000000
