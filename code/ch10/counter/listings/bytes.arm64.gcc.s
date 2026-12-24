// GCC 16.2.0, arm64
// gcc -std=c17 -O2 -S c/counter.c
bytes:
        mov     w2, 1
        str     w2, [x0]
        mov     w2, 2
        strb    w2, [x1]
        ldr     w0, [x0]
        ret
