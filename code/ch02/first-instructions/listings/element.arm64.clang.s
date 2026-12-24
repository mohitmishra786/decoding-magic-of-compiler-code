// Clang 23.1.8, arm64
// clang -std=c17 -O2 -S c/ops.c
element:
        ldr     w0, [x0, x1, lsl #2]
        ret
