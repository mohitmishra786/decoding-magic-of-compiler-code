// GCC 16.2.0, arm64
// gcc -std=c17 -O3 -S c/multiply.c
multiply_rows:
        stp     x29, x30, [sp, -48]!
        mov     x3, x0
        mov     x29, sp
        stp     x19, x20, [sp, 16]
        mov     x20, x1
        add     x19, x2, 1048576
        stp     x21, x22, [sp, 32]
        mov     x21, x2
        add     x22, x0, 1048576
.L10:
        mov     x0, x3
        mov     w1, 0
        mov     x2, 2048
        bl      memset
        mov     x1, x21
        mov     x3, x0
        mov     x4, x20
.L14:
        ldr     s31, [x4, 4]
        add     x2, x1, 2048
        ld1r    {v30.4s}, [x4]
        mov     x0, 0
.L11:
        ldr     q0, [x1, x0]
        ldr     q28, [x3, x0]
        ldr     q29, [x2, x0]
        fmul    v0.4s, v0.4s, v30.4s
        fmul    v29.4s, v29.4s, v31.s[0]
        fadd    v28.4s, v0.4s, v28.4s
        fadd    v29.4s, v28.4s, v29.4s
        str     q29, [x3, x0]
        add     x0, x0, 16
        cmp     x0, 2048
        bne     .L11
        add     x1, x1, 4096
        add     x4, x4, 8
        cmp     x19, x1
        bne     .L14
        add     x3, x3, 2048
        add     x20, x20, 2048
        cmp     x3, x22
        bne     .L10
        ldp     x19, x20, [sp, 16]
        ldp     x21, x22, [sp, 32]
        ldp     x29, x30, [sp], 48
        ret
