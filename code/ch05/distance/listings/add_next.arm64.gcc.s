// GCC 16.2.0, arm64
// gcc -std=c17 -O3 -S c/distance.c
add_next:
        cmp     w1, 1
        ble     .L16
        sub     w2, w1, #2
        cmp     w2, 2
        bls     .L20
        sub     w1, w1, #1
        mov     x2, x0
        lsr     w3, w1, 2
        add     x4, x0, w3, uxtw 4
.L19:
        ldr     q31, [x2]
        ldr     q30, [x2, 4]
        add     v30.4s, v31.4s, v30.4s
        str     q30, [x2], 16
        cmp     x4, x2
        bne     .L19
        lsl     w2, w3, 2
        cmp     w1, w2
        beq     .L16
.L18:
        ubfiz   x3, x2, 2, 32
        add     w5, w2, 1
        add     x7, x3, 4
        add     x8, x0, w2, uxtw 2
        ldr     w6, [x0, x3]
        ldr     w4, [x0, x7]
        add     w6, w6, w4
        str     w6, [x0, x3]
        cmp     w5, w1
        bge     .L16
        add     x3, x3, 8
        add     w2, w2, 2
        ldr     w5, [x0, x3]
        add     w4, w4, w5
        str     w4, [x0, x7]
        cmp     w1, w2
        ble     .L16
        ldr     w1, [x8, 12]
        add     w1, w1, w5
        str     w1, [x0, x3]
.L16:
        ret
.L20:
        sub     w1, w1, #1
        mov     w2, 0
        b       .L18
