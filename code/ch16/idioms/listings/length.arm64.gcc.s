// GCC 16.2.0, arm64
// gcc -std=c17 -O2 -S c/idioms.c
length:
        ldrb    w1, [x0]
        cbz     w1, .L19
        stp     x29, x30, [sp, -16]!
        add     x0, x0, 1
        mov     x29, sp
        bl      strlen
        ldp     x29, x30, [sp], 16
        add     x0, x0, 1
        ret
.L19:
        mov     x0, 0
        ret
