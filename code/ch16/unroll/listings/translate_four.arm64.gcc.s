// GCC 16.2.0, arm64
// gcc -std=c17 -O2 -S c/unroll.c
translate_four:
        cbz     x2, .L9
        ands    x5, x2, 3
        mov     x4, 0
        beq     .L11
        cmp     x5, 1
        beq     .L24
        cmp     x5, 2
        beq     .L25
        ldrb    w5, [x1]
        mov     x4, 1
        ldrb    w5, [x3, x5]
        strb    w5, [x0]
.L25:
        ldrb    w5, [x1, x4]
        ldrb    w5, [x3, x5]
        strb    w5, [x0, x4]
        add     x4, x4, 1
.L24:
        ldrb    w5, [x1, x4]
        ldrb    w5, [x3, x5]
        strb    w5, [x0, x4]
        add     x4, x4, 1
        cmp     x2, x4
        beq     .L9
.L11:
        ldrb    w5, [x1, x4]
        add     x6, x4, 1
        ldrb    w5, [x3, x5]
        strb    w5, [x0, x4]
        add     x4, x4, 2
        ldrb    w5, [x1, x6]
        ldrb    w5, [x3, x5]
        strb    w5, [x0, x6]
        ldrb    w5, [x1, x4]
        ldrb    w5, [x3, x5]
        strb    w5, [x0, x4]
        add     x4, x6, 2
        ldrb    w5, [x1, x4]
        ldrb    w5, [x3, x5]
        strb    w5, [x0, x4]
        add     x4, x6, 3
        cmp     x2, x4
        bne     .L11
.L9:
        ret
