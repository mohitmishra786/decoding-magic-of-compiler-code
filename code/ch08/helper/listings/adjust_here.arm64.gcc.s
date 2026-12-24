// GCC 16.2.0, arm64
// gcc -std=c17 -O3 -S c/helper.c
adjust_here:
        cmp     w1, 0
        ble     .L1
        sub     w2, w1, #1
        cmp     w2, 2
        bls     .L5
        lsr     w4, w1, 2
        mov     x2, x0
        add     x3, x0, w4, uxtw 4
.L4:
        ldr     q31, [x2]
        usra    v31.4s, v31.4s, 2
        str     q31, [x2], 16
        cmp     x3, x2
        bne     .L4
        lsl     w2, w4, 2
        cmp     w1, w2
        beq     .L1
.L3:
        ubfiz   x3, x2, 2, 32
        ldr     w4, [x0, x3]
        add     w4, w4, w4, lsr 2
        str     w4, [x0, x3]
        add     w4, w2, 1
        cmp     w1, w4
        ble     .L1
        add     x5, x3, 4
        add     w2, w2, 2
        ldr     w4, [x0, x5]
        add     w4, w4, w4, lsr 2
        str     w4, [x0, x5]
        cmp     w1, w2
        ble     .L1
        add     x3, x3, 8
        ldr     w1, [x0, x3]
        add     w1, w1, w1, lsr 2
        str     w1, [x0, x3]
.L1:
        ret
.L5:
        mov     w2, 0
        b       .L3
