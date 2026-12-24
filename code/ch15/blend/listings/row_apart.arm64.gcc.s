// GCC 16.2.0, arm64
// gcc -std=c17 -O2 -S c/blend.c
row_apart:
        cbz     x3, .L22
        stp     x29, x30, [sp, -64]!
        mov     x29, sp
        stp     x19, x20, [sp, 16]
        mov     x20, x3
        mov     x19, 0
        stp     x21, x22, [sp, 32]
        mov     x21, x0
        mov     x22, x1
        str     x23, [sp, 48]
        mov     x23, x2
.L16:
        ldr     w1, [x23, x19, lsl 2]
        ldr     w0, [x22, x19, lsl 2]
        bl      blend_apart
        str     w0, [x21, x19, lsl 2]
        add     x19, x19, 1
        cmp     x20, x19
        bne     .L16
        ldr     x23, [sp, 48]
        ldp     x19, x20, [sp, 16]
        ldp     x21, x22, [sp, 32]
        ldp     x29, x30, [sp], 64
        ret
.L22:
        ret
