// GCC 16.2.0, arm64
// gcc -std=c17 -O3 -S c/distance.c
add_8_back:
        cmp     w1, 8
        ble     .L6
        sub     w2, w1, #9
        cmp     w2, 2
        bls     .L12
        lsr     w3, w1, 2
        sub     w8, w1, #8
        sub     w4, w3, #3
        sub     w5, w3, #2
        add     x2, x0, 32
        cmp     w4, 1
        bls     .L13
        sub     w4, w3, #5
        mov     w3, 0
        and     w4, w4, -2
        add     w4, w4, 2
        ldp     q30, q31, [x0]
        mov     w7, w4
.L10:
        ldp     q29, q28, [x2]
        mov     x6, x2
        add     w3, w3, 2
        add     v29.4s, v29.4s, v30.4s
        add     v28.4s, v28.4s, v31.4s
        mov     v30.16b, v29.16b
        mov     v31.16b, v28.16b
        stp     q29, q28, [x2], 32
        cmp     w4, w3
        bne     .L10
.L9:
        ldr     q27, [x2]
        add     w3, w7, 1
        ldr     q26, [x6]
        add     v26.4s, v27.4s, v26.4s
        str     q26, [x2]
        cmp     w5, w3
        bhi     .L15
.L11:
        lsl     w5, w5, 2
        add     w2, w5, 8
        cmp     w8, w5
        beq     .L6
.L8:
        ubfiz   x6, x2, 2, 32
        sub     w5, w2, #8
        add     w3, w2, 1
        ldr     w4, [x0, x6]
        ldr     w5, [x0, x5, lsl 2]
        add     w4, w4, w5
        str     w4, [x0, x6]
        cmp     w1, w3
        ble     .L6
        ubfiz   x4, x3, 2, 32
        sub     w3, w3, #8
        add     w2, w2, 2
        ldr     w5, [x0, x3, lsl 2]
        ldr     w3, [x0, x4]
        add     w3, w3, w5
        str     w3, [x0, x4]
        cmp     w1, w2
        ble     .L6
        ubfiz   x3, x2, 2, 32
        sub     w2, w2, #8
        ldr     w1, [x0, x3]
        ldr     w2, [x0, x2, lsl 2]
        add     w1, w1, w2
        str     w1, [x0, x3]
.L6:
        ret
.L15:
        ldr     q25, [x2, 16]
        ldr     q24, [x6, 16]
        add     v24.4s, v25.4s, v24.4s
        str     q24, [x2, 16]
        b       .L11
.L12:
        mov     w2, 8
        b       .L8
.L13:
        mov     x6, x0
        mov     w7, 0
        b       .L9
