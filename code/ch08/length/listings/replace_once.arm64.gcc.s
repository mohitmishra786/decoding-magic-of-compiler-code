// GCC 16.2.0, arm64
// gcc -std=c17 -O2 -S c/length.c
replace_once:
        stp     x29, x30, [sp, -32]!
        mov     x29, sp
        str     x19, [sp, 16]
        mov     x19, x0
        bl      strlen
        cbz     x0, .L22
        mov     x1, x19
        add     x0, x19, x0
        mov     w3, 95
.L25:
        ldrb    w2, [x1]
        cmp     w2, 32
        bne     .L24
        strb    w3, [x1]
.L24:
        add     x1, x1, 1
        cmp     x1, x0
        bne     .L25
.L22:
        ldr     x19, [sp, 16]
        ldp     x29, x30, [sp], 32
        ret
