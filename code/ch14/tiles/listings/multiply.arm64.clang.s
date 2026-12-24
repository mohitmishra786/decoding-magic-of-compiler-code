// Clang 23.1.8, arm64
// clang -std=c17 -O3 -S c/multiply.c
multiply:
        adrp    x8, :got:a
        adrp    x9, :got:c
        adrp    x10, :got:b
        ldr     x8, [x8, :got_lo12:a]
        ldr     x9, [x9, :got_lo12:c]
        ldr     x10, [x10, :got_lo12:b]
        mov     x11, xzr
.LBB0_1:
        add     x13, x9, x11, lsl #12
        mov     x12, xzr
        mov     x14, x10
.LBB0_2:
        ldr     d0, [x13, x12, lsl #3]
        mov     x15, xzr
        mov     x16, x14
.LBB0_3:
        ldr     d1, [x8, x15]
        ldr     d2, [x16]
        add     x15, x15, #8
        cmp     x15, #1, lsl #12
        add     x16, x16, #1, lsl #12
        fmadd   d0, d1, d2, d0
        b.ne    .LBB0_3
        str     d0, [x13, x12, lsl #3]
        add     x12, x12, #1
        add     x14, x14, #8
        cmp     x12, #512
        b.ne    .LBB0_2
        add     x11, x11, #1
        add     x8, x8, #1, lsl #12
        cmp     x11, #512
        b.ne    .LBB0_1
        ret
