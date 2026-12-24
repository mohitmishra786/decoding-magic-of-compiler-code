// GCC 16.2.0, arm64
// gcc -std=c17 -O2 -S c/recursion.c
factorial:
        mov     w1, w0
        mov     w0, 1
        cbz     w1, .L1
.L2:
        mul     w0, w0, w1
        subs    w1, w1, #1
        bne     .L2
.L1:
        ret
