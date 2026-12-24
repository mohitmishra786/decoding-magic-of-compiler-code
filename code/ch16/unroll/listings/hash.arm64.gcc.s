// GCC 16.2.0, arm64
// gcc -std=c17 -O2 -S c/unroll.c
hash:
        cbz     x1, .L37
        mov     x2, x0
        add     x1, x0, x1
        mov     w0, 0
.L36:
        lsl     w3, w0, 5
        sub     w0, w3, w0
        ldrb    w3, [x2], 1
        add     w0, w3, w0
        cmp     x2, x1
        bne     .L36
        ret
.L37:
        mov     w0, 0
        ret
