// GCC 16.2.0, arm64
// gcc -std=c17 -O2 -S c/formula.c
multiples:
        mov     w4, w0
        cbz     w0, .L10
        mov     w2, 0
        mov     w0, 0
.L9:
        udiv    w3, w2, w1
        msub    w3, w3, w1, w2
        add     w2, w2, 1
        cmp     w3, 0
        cinc    w0, w0, eq
        cmp     w4, w2
        bne     .L9
        ret
.L10:
        mov     w0, 0
        ret
