// GCC 16.2.0, arm64
// gcc -std=c17 -O2 -S c/add.c
add_twice_restrict:
        ldr     w3, [x2]
        ldr     w2, [x0]
        add     w2, w2, w3
        str     w2, [x0]
        ldr     w0, [x1]
        add     w0, w0, w3
        str     w0, [x1]
        ret
