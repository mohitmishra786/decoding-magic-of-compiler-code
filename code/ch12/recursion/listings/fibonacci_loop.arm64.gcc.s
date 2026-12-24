// GCC 16.2.0, arm64
// gcc -std=c17 -O2 -S c/recursion.c
fibonacci_loop:
        cbz     w0, .L73
        sub     w1, w0, #1
        mov     w2, 1
        mov     w3, 0
.L75:
        mov     w0, w2
        sub     w1, w1, #1
        add     w2, w2, w3
        mov     w3, w0
        cmn     w1, #1
        bne     .L75
.L73:
        ret
