// Clang 23.1.8, arm64
// clang -std=c17 -O2 -S c/fields.c
set_mode_plain:
        and     w8, w1, #0x7
        strb    w8, [x0, #1]
        ret
