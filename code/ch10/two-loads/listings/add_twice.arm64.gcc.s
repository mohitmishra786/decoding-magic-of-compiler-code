// GCC 16.2.0, arm64
// gcc -std=c17 -O2 -S c/add.c
add_twice:
        ldr     w3, [x0]
        ldr     w4, [x2]
        add     w3, w3, w4
        str     w3, [x0]
        ldr     w0, [x1]
        ldr     w2, [x2]
        add     w0, w0, w2
        str     w0, [x1]
        ret
