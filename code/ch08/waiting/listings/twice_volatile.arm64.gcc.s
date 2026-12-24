// GCC 16.2.0, arm64
// gcc -std=c17 -O2 -S c/wait.c
twice_volatile:
        ldr     w1, [x0]
        ldr     w0, [x0]
        add     w0, w1, w0
        ret
