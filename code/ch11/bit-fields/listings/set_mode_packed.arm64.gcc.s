// GCC 16.2.0, arm64
// gcc -std=c17 -O2 -S c/fields.c
set_mode_packed:
        ldrh    w2, [x0]
        bfi     w2, w1, 1, 3
        strh    w2, [x0]
        ret
