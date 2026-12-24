// GCC 16.2.0, arm64
// gcc -std=c17 -O2 -S c/unroll.c
translate_8:
        mov     x3, 0
.L32:
        ldrb    w4, [x1, x3]
        ldrb    w4, [x2, x4]
        strb    w4, [x0, x3]
        add     x3, x3, 1
        cmp     x3, 8
        bne     .L32
        ret
