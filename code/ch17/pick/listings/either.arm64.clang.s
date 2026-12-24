// Clang 23.1.8, arm64
// clang -std=c17 -O2 -S c/pick.c
either:
        cmp     w0, #0
        csel    x8, x2, x1, eq
        ldr     w0, [x8]
        ret
