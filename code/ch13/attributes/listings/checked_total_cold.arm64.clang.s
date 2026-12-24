// Clang 23.1.8, arm64
// clang -std=c17 -O2 -S c/attributes.c
checked_total_cold:
        stp     x29, x30, [sp, #-48]!
        cmp     w1, #1
        stp     x22, x21, [sp, #16]
        mov     x29, sp
        stp     x20, x19, [sp, #32]
        b.lt    .LBB5_5
        mov     x19, x0
        mov     x21, xzr
        mov     w20, wzr
        mov     w22, w1
        b       .LBB5_3
.LBB5_2:
        add     x21, x21, #1
        add     w20, w8, w20
        cmp     x22, x21
        b.eq    .LBB5_6
.LBB5_3:
        ldr     w8, [x19, x21, lsl #2]
        tbz     w8, #31, .LBB5_2
        mov     w0, w21
        bl      report_cold
        ldr     w8, [x19, x21, lsl #2]
        b       .LBB5_2
.LBB5_5:
        mov     w20, wzr
.LBB5_6:
        mov     w0, w20
        ldp     x20, x19, [sp, #32]
        ldp     x22, x21, [sp, #16]
        ldp     x29, x30, [sp], #48
        ret
