// Clang 23.1.8, arm64
// clang -std=c17 -O2 -S c/bytes.c
read_big:
        ldr     w8, [x0]
        rev     w0, w8
        ret
