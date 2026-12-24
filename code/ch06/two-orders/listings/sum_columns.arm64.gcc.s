// GCC 16.2.0, arm64
// gcc -std=c17 -O2 -S c/walk.c
sum_columns:
        movi    v31.4s, 0
        mov     x2, x0
        add     x1, x0, 4194304
        add     x3, x0, 4096
.L8:
        mov     x0, x2
.L9:
        ldr     q30, [x0]
        add     x0, x0, 4096
        add     v31.4s, v31.4s, v30.4s
        cmp     x1, x0
        bne     .L9
        add     x2, x2, 16
        add     x1, x1, 16
        cmp     x3, x2
        bne     .L8
        addv    s31, v31.4s
        fmov    w0, s31
        ret
