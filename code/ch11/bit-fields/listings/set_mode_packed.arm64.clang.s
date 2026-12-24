// Clang 23.1.8, arm64
// clang -std=c17 -O2 -S c/fields.c
set_mode_packed:
        ldrh    w8, [x0]
        ubfiz   w9, w1, #1, #3
        and     w8, w8, #0xfffffff1
        orr     w8, w8, w9
        strh    w8, [x0]
        ret
