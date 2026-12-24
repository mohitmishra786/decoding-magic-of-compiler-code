// GCC 16.2.0, arm64
// gcc -std=c17 -O3 -S c/walk.c
sum_columns:
        mov     x1, x0
        mov     w0, 0
        add     x3, x1, 4096
        add     x5, x1, 4198400
        mov     x2, x3
.L8:
        movi    v31.4s, 0
.L9:
        ldr     q30, [x1], 16
        add     v31.4s, v31.4s, v30.4s
        cmp     x1, x2
        bne     .L9
        addv    s31, v31.4s
        add     x2, x2, 4096
        mov     x1, x3
        fmov    w4, s31
        add     w0, w0, w4
        cmp     x2, x5
        beq     .L7
        add     x3, x3, 4096
        b       .L8
.L7:
        ret
