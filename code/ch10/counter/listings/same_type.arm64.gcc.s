// GCC 16.2.0, arm64
// gcc -std=c17 -O2 -S c/counter.c
same_type:
        mov     w2, 1
        str     w2, [x0]
        mov     w2, 2
        str     w2, [x1]
        ldr     w0, [x0]
        ret
