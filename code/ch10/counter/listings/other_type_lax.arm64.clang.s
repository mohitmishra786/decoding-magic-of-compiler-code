// Clang 23.1.8, arm64
// clang -std=c17 -O2 -fno-strict-aliasing -S c/counter.c
other_type:
        mov     w8, #1
        mov     w9, #1073741824
        str     w8, [x0]
        str     w9, [x1]
        ldr     w0, [x0]
        ret
