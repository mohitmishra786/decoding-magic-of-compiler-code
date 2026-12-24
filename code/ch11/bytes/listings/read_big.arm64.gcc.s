// GCC 16.2.0, arm64
// gcc -std=c17 -O2 -S c/bytes.c
read_big:
        ldr     w0, [x0]
        rev     w0, w0
        ret
