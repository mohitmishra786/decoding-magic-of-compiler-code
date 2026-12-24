// GCC 16.2.0, arm64
// gcc -std=c17 -O2 -S c/late.c
share:
        cbz     w1, .L5
        sdiv    w0, w0, w1
        ret
.L5:
        mov     w0, -1
        ret
