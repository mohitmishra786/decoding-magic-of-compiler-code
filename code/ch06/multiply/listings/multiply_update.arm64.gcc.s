// GCC 16.2.0, arm64
// gcc -std=c17 -O3 -S c/multiply.c
multiply_update:
        mov     x6, x0
        mov     x4, x1
        add     x7, x0, 1048576
.L28:
        mov     x5, 0
.L32:
        ldr     q31, [x6, x5]
        add     x3, x2, x5
        mov     x0, 0
.L29:
        ubfiz   x1, x0, 11, 32
        ldr     s30, [x4, x0, lsl 2]
        add     x0, x0, 1
        ldr     q29, [x3, x1]
        fmul    v29.4s, v29.4s, v30.s[0]
        fadd    v31.4s, v31.4s, v29.4s
        cmp     x0, 512
        bne     .L29
        str     q31, [x6, x5]
        add     x5, x5, 16
        cmp     x5, 2048
        bne     .L32
        add     x6, x6, 2048
        add     x4, x4, 2048
        cmp     x6, x7
        bne     .L28
        ret
