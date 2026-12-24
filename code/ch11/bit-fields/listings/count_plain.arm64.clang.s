// Clang 23.1.8, arm64
// clang -std=c17 -O2 -S c/fields.c
count_plain:
        ldrh    w0, [x0, #2]
        ret
