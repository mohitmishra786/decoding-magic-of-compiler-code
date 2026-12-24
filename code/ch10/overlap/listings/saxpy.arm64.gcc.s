// GCC 16.2.0, arm64
// gcc -std=c17 -O3 -S c/saxpy.c
saxpy:
        cmp     w2, 0
        ble     .L1
        sub     w3, w2, #1
        cmp     w3, 4
        bls     .L3
        sub     x3, x0, x1
        sub     x3, x3, #4
        cmp     x3, 8
        bls     .L3
        lsr     w4, w2, 2
        lsr     w5, w2, 2
        mov     x3, 0
        lsl     x4, x4, 4
.L4:
        ldr     q16, [x1, x3]
        ldr     q7, [x0, x3]
        fmul    v16.4s, v16.4s, v0.s[0]
        fadd    v7.4s, v16.4s, v7.4s
        str     q7, [x0, x3]
        add     x3, x3, 16
        cmp     x4, x3
        bne     .L4
        lsl     w3, w5, 2
        cmp     w2, w3
        beq     .L1
        ubfiz   x4, x3, 2, 32
        add     w5, w3, 1
        ldr     s6, [x1, x4]
        ldr     s5, [x0, x4]
        fmul    s6, s0, s6
        fadd    s5, s5, s6
        str     s5, [x0, x4]
        cmp     w2, w5
        ble     .L1
        add     x5, x4, 4
        add     w3, w3, 2
        ldr     s4, [x1, x5]
        ldr     s3, [x0, x5]
        fmul    s4, s0, s4
        fadd    s3, s3, s4
        str     s3, [x0, x5]
        cmp     w2, w3
        ble     .L1
        add     x4, x4, 8
        ldr     s2, [x1, x4]
        ldr     s1, [x0, x4]
        fmul    s2, s0, s2
        fadd    s1, s1, s2
        str     s1, [x0, x4]
.L1:
        ret
.L3:
        ubfiz   x2, x2, 2, 32
        mov     x3, 0
.L5:
        ldr     s31, [x1, x3]
        ldr     s30, [x0, x3]
        fmul    s31, s0, s31
        fadd    s30, s30, s31
        str     s30, [x0, x3]
        add     x3, x3, 4
        cmp     x2, x3
        bne     .L5
        ret
