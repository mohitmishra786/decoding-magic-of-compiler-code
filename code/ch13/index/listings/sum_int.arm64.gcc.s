// GCC 16.2.0, arm64
// gcc -std=c17 -O3 -S c/index.c
sum_int:
        mov     x6, x0
        cmp     w2, 0
        ble     .L5
        sub     w0, w2, #1
        cmp     w0, 2
        bls     .L6
        lsr     w4, w2, 2
        add     x3, x6, w1, sxtw 2
        movi    v31.4s, 0
        add     x5, x3, w4, uxtw 4
.L4:
        ldr     q30, [x3], 16
        add     v31.4s, v30.4s, v31.4s
        cmp     x5, x3
        bne     .L4
        addv    s31, v31.4s
        lsl     w3, w4, 2
        fmov    w0, s31
        cmp     w2, w3
        beq     .L1
.L3:
        add     w5, w1, w3
        add     w4, w3, 1
        ldr     w5, [x6, w5, sxtw 2]
        add     w0, w0, w5
        cmp     w2, w4
        ble     .L1
        add     w4, w1, w4
        add     w3, w3, 2
        ldr     w4, [x6, w4, sxtw 2]
        add     w0, w0, w4
        cmp     w2, w3
        ble     .L1
        add     w1, w1, w3
        ldr     w1, [x6, w1, sxtw 2]
        add     w0, w0, w1
.L1:
        ret
.L5:
        mov     w0, 0
        ret
.L6:
        mov     w3, 0
        mov     w0, 0
        b       .L3
