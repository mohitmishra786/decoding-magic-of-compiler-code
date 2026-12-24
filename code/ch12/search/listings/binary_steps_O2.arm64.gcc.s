// GCC 16.2.0, arm64
// gcc -std=c17 -O2 -S c/search.c
binary_steps:
        cmp     w1, 0
        ble     .L25
        mov     x4, x0
        cmp     w1, 1
        beq     .L26
.L24:
        asr     w3, w1, 1
        sub     w5, w3, #1
        sub     w1, w1, w3
        ldr     w5, [x4, x5, lsl 2]
        cmp     w5, w2
        csel    w5, w3, wzr, lt
        add     x4, x4, x5, lsl 2
        cmp     w1, 1
        bgt     .L24
        sub     x0, x4, x0
        ubfx    x0, x0, 2, 32
.L23:
        ldr     w1, [x4]
        cmp     w1, w2
        cinc    w0, w0, lt
        ret
.L25:
        mov     w0, 0
        ret
.L26:
        mov     w0, 0
        b       .L23
