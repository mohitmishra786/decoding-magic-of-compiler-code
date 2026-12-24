// Clang 23.1.8, arm64
// clang -std=c17 -O2 -S c/ops.c
field:
        ldr     w0, [x0, #8]
        ret
