// Clang 23.1.8, arm64
// clang -std=c17 -O3 -S c/multiply.c
multiply_update:
        mov     x8, xzr
.LBB3_1:
        add     x10, x0, x8, lsl #11
        mov     x9, xzr
        mov     x11, x2
.LBB3_2:
        ldr     s0, [x10, x9, lsl #2]
        mov     x12, xzr
        mov     x13, x11
.LBB3_3:
        ldr     s1, [x1, x12]
        ldr     s2, [x13]
        add     x12, x12, #4
        cmp     x12, #2048
        add     x13, x13, #2048
        fmadd   s0, s1, s2, s0
        b.ne    .LBB3_3
        str     s0, [x10, x9, lsl #2]
        add     x9, x9, #1
        add     x11, x11, #4
        cmp     x9, #512
        b.ne    .LBB3_2
        add     x8, x8, #1
        add     x1, x1, #2048
        cmp     x8, #512
        b.ne    .LBB3_1
        ret
