// Clang 23.1.8, arm64
// clang -std=c17 -O2 -S c/wait.c
twice_plain:
        ldr     w8, [x0]
        lsl     w0, w8, #1
        ret
