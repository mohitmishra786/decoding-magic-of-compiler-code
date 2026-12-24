// GCC 16.2.0, arm64
// gcc -std=c17 -O2 -S c/fields.c
set_mode_plain:
        and     w1, w1, 7
        strb    w1, [x0, 1]
        ret
