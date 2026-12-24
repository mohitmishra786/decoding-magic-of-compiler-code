// GCC 16.2.0, arm64
// gcc -std=c17 -O2 -S c/pick.c
value_or:
        cbz     x0, .L8
        ldr     w0, [x0]
        ret
.L8:
        mov     w0, w1
        ret
