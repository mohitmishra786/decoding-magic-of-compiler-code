// GCC 16.2.0, arm64
// gcc -std=c17 -O3 -S c/search.c
linear_exit:
        cmp     w1, 0
        ble     .L8
        neg     x6, x0, lsr 2
        mov     w7, 5
        and     w4, w6, 3
        sub     w5, w1, #1
        add     w3, w4, 4
        cmp     w3, w7
        csel    w3, w3, w7, cs
        cmp     w5, w3
        bcc     .L9
        cbz     w4, .L10
        ldr     w3, [x0]
        cmp     w2, w3
        ble     .L11
        tbz     x6, 1, .L12
        ldr     w3, [x0, 4]
        cmp     w2, w3
        ble     .L13
        cmp     w4, 3
        bne     .L14
        ldr     w3, [x0, 8]
        cmp     w2, w3
        ble     .L15
        mov     w7, w4
.L5:
        sub     w6, w1, w4
        ubfiz   x4, x4, 2, 2
        dup     v30.4s, w2
        add     x4, x0, x4
        and     w5, w6, -4
        mov     w3, 0
        b       .L7
.L6:
        add     w3, w3, 4
        cmp     w3, w5
        beq     .L25
.L7:
        ldr     q31, [x4]
        add     x4, x4, 16
        cmge    v31.4s, v31.4s, v30.4s
        umaxp   v31.4s, v31.4s, v31.4s
        fmov    x8, d31
        cbz     x8, .L6
.L23:
        add     w3, w3, w7
.L4:
        ldr     w4, [x0, w3, uxtw 2]
        cmp     w4, w2
        bge     .L1
        add     w4, w3, 1
        cmp     w4, w1
        bge     .L8
        add     x0, x0, w3, uxtw 2
        ldr     w5, [x0, 4]
        cmp     w2, w5
        ble     .L21
        add     w4, w3, 2
        cmp     w1, w4
        ble     .L8
        ldr     w5, [x0, 8]
        cmp     w2, w5
        ble     .L21
        add     w4, w3, 3
        cmp     w1, w4
        ble     .L8
        ldr     w5, [x0, 12]
        cmp     w2, w5
        ble     .L21
        add     w4, w3, 4
        cmp     w1, w4
        ble     .L8
        ldr     w5, [x0, 16]
        cmp     w2, w5
        ble     .L21
        add     w4, w3, 5
        cmp     w1, w4
        ble     .L8
        ldr     w5, [x0, 20]
        cmp     w2, w5
        ble     .L21
        add     w4, w3, 6
        cmp     w1, w4
        ble     .L8
        ldr     w5, [x0, 24]
        cmp     w2, w5
        ble     .L21
        add     w3, w3, 7
        cmp     w1, w3
        ble     .L8
        ldr     w0, [x0, 28]
        cmp     w2, w0
        csel    w3, w3, w1, le
.L1:
        mov     w0, w3
        ret
.L25:
        cmp     w6, w3
        bne     .L23
.L8:
        mov     w3, w1
        mov     w0, w3
        ret
.L10:
        mov     w7, 0
        b       .L5
.L21:
        mov     w3, w4
        mov     w0, w3
        ret
.L9:
        mov     w3, 0
        b       .L4
.L15:
        mov     w3, 2
        b       .L1
.L11:
        mov     w3, 0
        b       .L1
.L12:
        mov     w7, 1
        b       .L5
.L13:
        mov     w3, 1
        b       .L1
.L14:
        mov     w7, 2
        b       .L5
