// Clang 23.1.8, arm64
// clang -std=c17 -O2 -S c/length.c
replace_spaces:
        ldrb    w8, [x0]
        cbz     w8, .LBB1_6
        stp     x29, x30, [sp, #-48]!
        str     x21, [sp, #16]
        mov     w21, #95
        mov     x29, sp
        stp     x20, x19, [sp, #32]
        mov     x19, x0
        mov     x20, xzr
        b       .LBB1_3
.LBB1_2:
        mov     x0, x19
        add     x20, x20, #1
        bl      strlen
        cmp     x20, x0
        b.hs    .LBB1_5
.LBB1_3:
        ldrb    w8, [x19, x20]
        cmp     w8, #32
        b.ne    .LBB1_2
        strb    w21, [x19, x20]
        b       .LBB1_2
.LBB1_5:
        ldp     x20, x19, [sp, #32]
        ldr     x21, [sp, #16]
        ldp     x29, x30, [sp], #48
.LBB1_6:
        ret
