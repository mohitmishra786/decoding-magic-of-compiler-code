// GCC 16.2.0, arm64
// gcc -std=c17 -O2 -S c/days.c
days:
        mov     w1, w0
        cmp     w0, 11
        bhi     .L3
        mov     x2, 1
        mov     x3, 2640
        lsl     x2, x2, x0
        mov     w0, 30
        tst     x2, x3
        bne     .L1
        cmp     w1, 2
        mov     w0, 31
        mov     w1, 28
        csel    w0, w0, w1, ne
.L1:
        ret
.L3:
        mov     w0, 31
        ret
