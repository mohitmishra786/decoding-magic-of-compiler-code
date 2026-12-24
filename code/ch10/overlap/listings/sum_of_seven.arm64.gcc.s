// GCC 16.2.0, arm64
// gcc -std=c17 -O3 -S c/saxpy.c
sum_of_seven:
        cmp     w1, 0
        ble     .L15
        ldp     x9, x2, [x0]
        ldp     x3, x4, [x0, 16]
        ldp     x5, x6, [x0, 32]
        ldp     x7, x8, [x0, 48]
        cmp     w1, 1
        beq     .L17
        sub     x0, x9, #4
        sub     x11, x0, x3
        sub     x10, x0, x2
        cmp     x11, 8
        sub     x11, x0, x4
        ccmp    x10, 8, 0, hi
        sub     x10, x0, x5
        ccmp    x11, 8, 0, hi
        sub     x11, x0, x6
        ccmp    x10, 8, 0, hi
        sub     x10, x0, x7
        ccmp    x11, 8, 0, hi
        sub     x0, x0, x8
        ccmp    x10, 8, 0, hi
        ccmp    x0, 8, 0, hi
        bls     .L17
        sub     w0, w1, #1
        mov     w10, w1
        cmp     w0, 2
        bls     .L22
        lsr     w10, w1, 2
        lsr     w11, w1, 2
        mov     x0, 0
        lsl     x10, x10, 4
.L19:
        ldr     q4, [x2, x0]
        ldr     q3, [x3, x0]
        ldr     q2, [x4, x0]
        fadd    v3.4s, v4.4s, v3.4s
        ldr     q1, [x5, x0]
        ldr     q0, [x6, x0]
        fadd    v2.4s, v3.4s, v2.4s
        ldr     q30, [x7, x0]
        ldr     q31, [x8, x0]
        fadd    v1.4s, v2.4s, v1.4s
        fadd    v0.4s, v1.4s, v0.4s
        fadd    v30.4s, v0.4s, v30.4s
        fadd    v31.4s, v30.4s, v31.4s
        str     q31, [x9, x0]
        add     x0, x0, 16
        cmp     x10, x0
        bne     .L19
        lsl     w0, w11, 2
        cmp     w1, w0
        beq     .L15
        sub     w10, w1, w0
        mov     w1, w0
        cmp     w10, 1
        beq     .L20
.L18:
        ubfiz   x0, x0, 2, 32
        and     w11, w10, -2
        ldr     d17, [x2, x0]
        ldr     d16, [x3, x0]
        ldr     d7, [x4, x0]
        ldr     d6, [x5, x0]
        fadd    v16.2s, v17.2s, v16.2s
        ldr     d5, [x6, x0]
        ldr     d28, [x7, x0]
        ldr     d29, [x8, x0]
        fadd    v7.2s, v16.2s, v7.2s
        fadd    v6.2s, v7.2s, v6.2s
        fadd    v5.2s, v6.2s, v5.2s
        fadd    v28.2s, v5.2s, v28.2s
        fadd    v29.2s, v28.2s, v29.2s
        str     d29, [x9, x0]
        tbz     x10, 0, .L15
        add     w1, w1, w11
.L20:
        ubfiz   x0, x1, 2, 32
        ldr     s22, [x2, x0]
        ldr     s21, [x3, x0]
        ldr     s20, [x4, x0]
        ldr     s19, [x5, x0]
        fadd    s21, s22, s21
        ldr     s18, [x6, x0]
        ldr     s26, [x7, x0]
        ldr     s27, [x8, x0]
        fadd    s20, s21, s20
        fadd    s19, s20, s19
        fadd    s18, s19, s18
        fadd    s26, s18, s26
        fadd    s27, s26, s27
        str     s27, [x9, x0]
.L15:
        ret
.L17:
        ubfiz   x1, x1, 2, 32
        mov     x0, 0
.L21:
        ldr     s3, [x2, x0]
        ldr     s2, [x3, x0]
        ldr     s1, [x4, x0]
        ldr     s0, [x5, x0]
        fadd    s2, s3, s2
        ldr     s23, [x6, x0]
        ldr     s24, [x7, x0]
        ldr     s25, [x8, x0]
        fadd    s1, s2, s1
        fadd    s0, s1, s0
        fadd    s23, s0, s23
        fadd    s24, s23, s24
        fadd    s25, s24, s25
        str     s25, [x9, x0]
        add     x0, x0, 4
        cmp     x1, x0
        bne     .L21
        ret
.L22:
        mov     w0, 0
        mov     w1, 0
        b       .L18
