// GCC 16.2.0, arm64
// gcc -std=c17 -O3 -S c/levels.c
add_to:
        cmp     w2, 0
        ble     .L1
        sub     w3, w2, #1
        cmp     w3, 2
        bls     .L5
        lsr     w4, w2, 2
        lsr     w5, w2, 2
        mov     x3, 0
        lsl     x4, x4, 4
.L4:
        ldr     q31, [x0, x3]
        ldr     q30, [x1, x3]
        add     v30.4s, v31.4s, v30.4s
        str     q30, [x0, x3]
        add     x3, x3, 16
        cmp     x4, x3
        bne     .L4
        lsl     w3, w5, 2
        cmp     w2, w3
        beq     .L1
.L3:
        ubfiz   x4, x3, 2, 32
        add     w5, w3, 1
        ldr     w6, [x0, x4]
        ldr     w7, [x1, x4]
        add     w6, w6, w7
        str     w6, [x0, x4]
        cmp     w2, w5
        ble     .L1
        add     x5, x4, 4
        add     w3, w3, 2
        ldr     w6, [x0, x5]
        ldr     w7, [x1, x5]
        add     w6, w6, w7
        str     w6, [x0, x5]
        cmp     w2, w3
        ble     .L1
        add     x4, x4, 8
        ldr     w2, [x1, x4]
        ldr     w1, [x0, x4]
        add     w1, w1, w2
        str     w1, [x0, x4]
.L1:
        ret
.L5:
        mov     w3, 0
        b       .L3
