// GCC 16.2.0, arm64
// gcc -std=c17 -O2 -S c/wait.c
twice_plain:
        ldr     w0, [x0]
        lsl     w0, w0, 1
        ret
