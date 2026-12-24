// Clang 23.1.8, arm64
// clang -std=c17 -O2 -S c/counter.c
bytes:
        mov     w8, #1
        mov     w9, #2
        str     w8, [x0]
        strb    w9, [x1]
        ldr     w0, [x0]
        ret
