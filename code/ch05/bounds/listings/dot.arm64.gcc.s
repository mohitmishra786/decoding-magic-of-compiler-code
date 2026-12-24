// GCC 16.2.0, arm64
// gcc -std=c17 -O3 -S c/dot.c
dot:
        mov     x5, x0
        cmp     w2, 0
        ble     .L5
        sub     w0, w2, #1
        cmp     w0, 2
        bls     .L6
        lsr     w4, w2, 2
        lsr     w0, w2, 2
        movi    v31.4s, 0
        mov     x3, 0
        lsl     x4, x4, 4
.L4:
        ldr     q29, [x5, x3]
        ldr     q30, [x1, x3]
        add     x3, x3, 16
        mla     v31.4s, v29.4s, v30.4s
        cmp     x4, x3
        bne     .L4
        addv    s31, v31.4s
        lsl     w3, w0, 2
        fmov    w0, s31
        cmp     w2, w3
        beq     .L1
.L3:
        ubfiz   x4, x3, 2, 32
        add     w6, w3, 1
        ldr     w8, [x5, x4]
        ldr     w7, [x1, x4]
        madd    w0, w8, w7, w0
        cmp     w2, w6
        ble     .L1
        add     x6, x4, 4
        add     w3, w3, 2
        ldr     w7, [x5, x6]
        ldr     w6, [x1, x6]
        madd    w0, w7, w6, w0
        cmp     w2, w3
        ble     .L1
        add     x4, x4, 8
        ldr     w2, [x1, x4]
        ldr     w1, [x5, x4]
        madd    w0, w2, w1, w0
.L1:
        ret
.L5:
        mov     w0, 0
        ret
.L6:
        mov     w3, 0
        mov     w0, 0
        b       .L3
