// Clang 23.1.8, arm64
// clang -std=c17 -O2 -S c/blend.c
row_apart:
        cbz     x3, .LBB2_4
        stp     x29, x30, [sp, #-48]!
        stp     x22, x21, [sp, #16]
        mov     x21, x1
        mov     x22, x0
        stp     x20, x19, [sp, #32]
        mov     x19, x3
        mov     x20, x2
        mov     x29, sp
.LBB2_2:
        ldr     w0, [x21], #4
        ldr     w1, [x20], #4
        bl      blend_apart
        subs    x19, x19, #1
        str     w0, [x22], #4
        b.ne    .LBB2_2
        ldp     x20, x19, [sp, #32]
        ldp     x22, x21, [sp, #16]
        ldp     x29, x30, [sp], #48
.LBB2_4:
        ret
