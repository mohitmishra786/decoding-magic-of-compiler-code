// GCC 16.2.0, arm64
// gcc -std=c17 -O2 -S c/walk.c
sum_rows:
        add     x3, x0, 4096
        mov     x1, x0
        mov     x2, x3
        add     x4, x0, 4198400
        mov     w0, 0
.L2:
        movi    v31.4s, 0
.L3:
        ldr     q30, [x1], 16
        add     v31.4s, v31.4s, v30.4s
        cmp     x1, x2
        bne     .L3
        addv    s31, v31.4s
        add     x2, x2, 4096
        fmov    w1, s31
        add     w0, w0, w1
        mov     x1, x3
        cmp     x2, x4
        beq     .L1
        add     x3, x3, 4096
        b       .L2
.L1:
        ret
