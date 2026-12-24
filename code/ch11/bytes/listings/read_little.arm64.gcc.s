// GCC 16.2.0, arm64
// gcc -std=c17 -O2 -S c/bytes.c
read_little:
        ldr     w0, [x0]
        ret
