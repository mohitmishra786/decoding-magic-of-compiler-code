// GCC 16.2.0, arm64
// gcc -std=c17 -O2 -S c/recursion.c
factorial_tail:
        mov     w2, w0
        mov     w0, w1
        cbz     w2, .L14
.L11:
        mul     w0, w0, w2
        subs    w2, w2, #1
        bne     .L11
.L14:
        ret
