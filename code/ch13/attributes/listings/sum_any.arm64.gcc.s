// GCC 16.2.0, arm64
// gcc -std=c17 -O3 -S c/attributes.c
sum_any:
        cbz     x1, .L10
        sub     x2, x1, #1
        cmp     x2, 2
        bls     .L11
        lsr     x4, x1, 2
        mov     x2, x0
        movi    v31.4s, 0
        add     x3, x0, x4, lsl 4
.L9:
        ldr     q30, [x2], 16
        add     v31.4s, v30.4s, v31.4s
        cmp     x3, x2
        bne     .L9
        addv    s31, v31.4s
        lsl     x3, x4, 2
        fmov    w2, s31
        cmp     x1, x3
        beq     .L6
.L8:
        ldr     w5, [x0, x3, lsl 2]
        add     x4, x3, 1
        add     w2, w2, w5
        cmp     x1, x4
        bls     .L6
        add     x0, x0, x3, lsl 2
        add     x3, x3, 2
        ldr     w4, [x0, 4]
        add     w2, w2, w4
        cmp     x1, x3
        bls     .L6
        ldr     w0, [x0, 8]
        add     w2, w2, w0
.L6:
        mov     w0, w2
        ret
.L10:
        mov     w2, 0
        mov     w0, w2
        ret
.L11:
        mov     x3, 0
        mov     w2, 0
        b       .L8
