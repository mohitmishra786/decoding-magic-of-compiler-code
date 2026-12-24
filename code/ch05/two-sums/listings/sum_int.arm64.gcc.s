// GCC 16.2.0, arm64
// gcc -std=c17 -O3 -S c/sum.c
sum_int:
        cmp     w1, 0
        ble     .L5
        sub     w2, w1, #1
        cmp     w2, 2
        bls     .L6
        lsr     w3, w1, 2
        mov     x2, x0
        movi    v31.4s, 0
        add     x4, x0, w3, uxtw 4
.L4:
        ldr     q30, [x2], 16
        add     v31.4s, v30.4s, v31.4s
        cmp     x4, x2
        bne     .L4
        addv    s31, v31.4s
        lsl     w3, w3, 2
        fmov    w2, s31
        cmp     w1, w3
        beq     .L1
.L3:
        ldr     w5, [x0, w3, uxtw 2]
        add     w4, w3, 1
        add     w2, w2, w5
        cmp     w1, w4
        ble     .L1
        add     x0, x0, w3, uxtw 2
        add     w3, w3, 2
        ldr     w4, [x0, 4]
        add     w2, w2, w4
        cmp     w1, w3
        ble     .L1
        ldr     w0, [x0, 8]
        add     w2, w2, w0
.L1:
        mov     w0, w2
        ret
.L5:
        mov     w2, 0
        mov     w0, w2
        ret
.L6:
        mov     w3, 0
        mov     w2, 0
        b       .L3
