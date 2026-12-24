// GCC 16.2.0, arm64
// gcc -std=c17 -O2 -S c/ops.c
element:
        ldr     w0, [x0, x1, lsl 2]
        ret
