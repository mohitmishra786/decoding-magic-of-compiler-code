// GCC 16.2.0, arm64
// gcc -std=c17 -O3 -S c/search.c
linear_count:
        cmp     w1, 0
        ble     .L30
        sub     w3, w1, #1
        cmp     w3, 2
        bls     .L31
        lsr     w4, w1, 2
        dup     v29.4s, w2
        movi    v30.4s, 0
        mov     x3, x0
        add     x5, x0, w4, uxtw 4
.L29:
        ldr     q31, [x3], 16
        cmgt    v31.4s, v29.4s, v31.4s
        sub     v30.4s, v30.4s, v31.4s
        cmp     x5, x3
        bne     .L29
        addv    s31, v30.4s
        lsl     w4, w4, 2
        fmov    w3, s31
        cmp     w1, w4
        beq     .L26
.L28:
        ldr     w6, [x0, w4, uxtw 2]
        add     w5, w4, 1
        cmp     w6, w2
        cinc    w3, w3, lt
        cmp     w1, w5
        ble     .L26
        add     x0, x0, w4, uxtw 2
        add     w4, w4, 2
        ldr     w5, [x0, 4]
        cmp     w2, w5
        cinc    w3, w3, gt
        cmp     w1, w4
        ble     .L26
        ldr     w0, [x0, 8]
        cmp     w2, w0
        cinc    w3, w3, gt
.L26:
        mov     w0, w3
        ret
.L30:
        mov     w3, 0
        mov     w0, w3
        ret
.L31:
        mov     w4, 0
        mov     w3, 0
        b       .L28
