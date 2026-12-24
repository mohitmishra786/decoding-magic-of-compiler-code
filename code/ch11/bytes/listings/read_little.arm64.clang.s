// Clang 23.1.8, arm64
// clang -std=c17 -O2 -S c/bytes.c
read_little:
        ldr     w0, [x0]
        ret
