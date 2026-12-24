// GCC 16.2.0, arm64
// gcc -std=c17 -O2 -S c/pick.c
either:
        cmp     w0, 0
        csel    x1, x1, x2, ne
        ldr     w0, [x1]
        ret
