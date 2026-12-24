// GCC 16.2.0, arm64
// gcc -std=c17 -O2 -S c/step.c
step_trusting:
        mov     w3, w0
        cmp     w0, 3
        beq     .L16
        bgt     .L17
        add     w0, w1, w1, lsl 1
        cmp     w3, 1
        beq     .L15
        cmp     w3, 2
        mov     w2, 85
        eor     w2, w1, w2
        csinc   w0, w2, w1, eq
.L15:
        ret
.L17:
        lsl     w2, w1, 2
        cmp     w0, 4
        csneg   w0, w2, w1, ne
        ret
.L16:
        mov     w0, 9363
        movk    w0, 0x9249, lsl 16
        smull   x0, w1, w0
        lsr     x0, x0, 32
        add     w0, w1, w0
        asr     w0, w0, 2
        sub     w0, w0, w1, asr 31
        ret
