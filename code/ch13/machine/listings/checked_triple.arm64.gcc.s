// GCC 16.2.0, arm64
// gcc -std=c17 -O2 -S c/checked.c
checked_triple:
        asr     x3, x0, 63
        lsl     x2, x0, 1
        adds    x2, x2, x0
        extr    x4, x3, x0, 63
        adc     x3, x3, x4
        mov     w0, 0
        cmp     x3, x2, asr 63
        bne     .L8
        adds    x2, x2, 1
        cset    w0, vc
.L8:
        str     x2, [x1]
        ret
