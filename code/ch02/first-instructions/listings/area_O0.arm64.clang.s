// Clang 23.1.8, arm64
// clang -std=c17 -O0 -S c/ops.c
area:
        sub     sp, sp, #16
        str     w0, [sp, #12]
        str     w1, [sp, #8]
        ldr     w8, [sp, #12]
        ldr     w9, [sp, #8]
        mul     w8, w8, w9
        str     w8, [sp, #4]
        ldr     w0, [sp, #4]
        add     sp, sp, #16
        ret
