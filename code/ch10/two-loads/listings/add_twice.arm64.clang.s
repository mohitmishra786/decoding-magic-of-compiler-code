// Clang 23.1.8, arm64
// clang -std=c17 -O2 -S c/add.c
add_twice:
        ldr     w8, [x2]
        ldr     w9, [x0]
        add     w8, w9, w8
        str     w8, [x0]
        ldr     w8, [x2]
        ldr     w9, [x1]
        add     w8, w9, w8
        str     w8, [x1]
        ret
