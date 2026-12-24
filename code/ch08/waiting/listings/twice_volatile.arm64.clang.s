// Clang 23.1.8, arm64
// clang -std=c17 -O2 -S c/wait.c
twice_volatile:
        ldr     w8, [x0]
        ldr     w9, [x0]
        add     w0, w9, w8
        ret
