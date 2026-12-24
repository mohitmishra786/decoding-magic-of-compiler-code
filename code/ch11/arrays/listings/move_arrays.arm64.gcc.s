// GCC 16.2.0, arm64
// gcc -std=c17 -O3 -S c/particles.c
move_arrays:
        cmp     w1, 0
        ble     .L6
        sub     w4, w1, #1
        ldr     x2, [x0]
        ldr     x3, [x0, 24]
        cmp     w4, 4
        bls     .L8
        sub     x0, x2, #4
        sub     x0, x0, x3
        cmp     x0, 8
        bls     .L8
        lsr     w4, w1, 2
        lsr     w5, w1, 2
        mov     x0, 0
        lsl     x4, x4, 4
.L9:
        ldr     q16, [x3, x0]
        ldr     q7, [x2, x0]
        fmul    v16.4s, v16.4s, v0.s[0]
        fadd    v7.4s, v16.4s, v7.4s
        str     q7, [x2, x0]
        add     x0, x0, 16
        cmp     x4, x0
        bne     .L9
        lsl     w0, w5, 2
        cmp     w1, w0
        beq     .L6
        ubfiz   x4, x0, 2, 32
        add     w5, w0, 1
        ldr     s6, [x3, x4]
        ldr     s5, [x2, x4]
        fmul    s6, s0, s6
        fadd    s5, s5, s6
        str     s5, [x2, x4]
        cmp     w1, w5
        ble     .L6
        add     x5, x4, 4
        add     w0, w0, 2
        ldr     s4, [x3, x5]
        ldr     s3, [x2, x5]
        fmul    s4, s0, s4
        fadd    s3, s3, s4
        str     s3, [x2, x5]
        cmp     w1, w0
        ble     .L6
        add     x4, x4, 8
        ldr     s2, [x3, x4]
        ldr     s1, [x2, x4]
        fmul    s2, s0, s2
        fadd    s1, s1, s2
        str     s1, [x2, x4]
.L6:
        ret
.L8:
        ubfiz   x1, x1, 2, 32
        mov     x0, 0
.L10:
        ldr     s31, [x3, x0]
        ldr     s30, [x2, x0]
        fmul    s31, s0, s31
        fadd    s30, s30, s31
        str     s30, [x2, x0]
        add     x0, x0, 4
        cmp     x1, x0
        bne     .L10
        ret
