// Clang 23.1.8, arm64
// clang -std=c17 -O2 -S c/fields.c
count_packed:
        ldrh    w8, [x0]
        lsr     w0, w8, #4
        ret
