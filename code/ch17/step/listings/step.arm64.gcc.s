// GCC 16.2.0, arm64
// gcc -std=c17 -O2 -S c/step.c
step:
        mov     w2, w0
        cmp     w0, 3
        beq     .L2
        bgt     .L3
        add     w0, w1, w1, lsl 1
        cmp     w2, 1
        beq     .L1
        cmp     w2, 2
        beq     .L5
        add     w0, w1, 1
        cbnz    w2, .L10
.L1:
        ret
.L3:
        neg     w0, w1
        cmp     w2, 4
        beq     .L1
        lsl     w0, w1, 2
        cmp     w2, 5
        beq     .L1
.L10:
        mov     w0, w1
        ret
.L5:
        mov     w0, 85
        eor     w0, w1, w0
        ret
.L2:
        mov     w0, 9363
        movk    w0, 0x9249, lsl 16
        smull   x0, w1, w0
        lsr     x0, x0, 32
        add     w0, w1, w0
        asr     w0, w0, 2
        sub     w0, w0, w1, asr 31
        ret
