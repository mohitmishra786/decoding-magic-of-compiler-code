// Clang 23.1.8, arm64
// clang -std=c17 -O2 -S c/ops.c
field_of_element:
        mov     w8, #12
        madd    x8, x1, x8, x0
        ldr     w0, [x8, #8]
        ret
