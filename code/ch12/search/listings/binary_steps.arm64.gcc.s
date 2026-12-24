// GCC 16.2.0, arm64
// gcc -std=c17 -O3 -S c/search.c
binary_steps:
        cmp     w1, 0
        ble     .L43
        cmp     w1, 1
        beq     .L44
        mov     x4, x0
.L42:
        asr     w3, w1, 1
        sub     w5, w3, #1
        sub     w1, w1, w3
        ldr     w5, [x4, x5, lsl 2]
        cmp     w5, w2
        csel    w3, w3, wzr, lt
        add     x4, x4, x3, lsl 2
        cmp     w1, 1
        bgt     .L42
        sub     x0, x4, x0
        ubfx    x1, x0, 2, 32
.L41:
        ldr     w0, [x4]
        cmp     w0, w2
        cinc    w0, w1, lt
        ret
.L43:
        mov     w0, 0
        ret
.L44:
        mov     x4, x0
        mov     w1, 0
        b       .L41
