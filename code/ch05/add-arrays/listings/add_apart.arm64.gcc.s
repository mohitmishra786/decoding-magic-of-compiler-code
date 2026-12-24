// GCC 16.2.0, arm64
// gcc -std=c17 -O3 -S c/add.c
add_apart:
        cmp     w3, 0
        ble     .L12
        sub     w4, w3, #1
        cmp     w4, 2
        bls     .L16
        lsr     w5, w3, 2
        lsr     w6, w3, 2
        mov     x4, 0
        lsl     x5, x5, 4
.L15:
        ldr     q31, [x1, x4]
        ldr     q30, [x2, x4]
        fadd    v30.4s, v31.4s, v30.4s
        str     q30, [x0, x4]
        add     x4, x4, 16
        cmp     x5, x4
        bne     .L15
        lsl     w4, w6, 2
        cmp     w3, w4
        beq     .L12
.L14:
        ubfiz   x5, x4, 2, 32
        add     w6, w4, 1
        ldr     s29, [x1, x5]
        ldr     s28, [x2, x5]
        fadd    s28, s29, s28
        str     s28, [x0, x5]
        cmp     w3, w6
        ble     .L12
        add     x6, x5, 4
        add     w4, w4, 2
        ldr     s27, [x1, x6]
        ldr     s26, [x2, x6]
        fadd    s26, s27, s26
        str     s26, [x0, x6]
        cmp     w3, w4
        ble     .L12
        add     x5, x5, 8
        ldr     s25, [x2, x5]
        ldr     s24, [x1, x5]
        fadd    s24, s25, s24
        str     s24, [x0, x5]
.L12:
        ret
.L16:
        mov     w4, 0
        b       .L14
