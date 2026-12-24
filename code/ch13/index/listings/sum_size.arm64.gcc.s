// GCC 16.2.0, arm64
// gcc -std=c17 -O3 -S c/index.c
sum_size:
        mov     x6, x0
        cbz     x2, .L18
        sub     x0, x2, #1
        cmp     x0, 2
        bls     .L19
        lsr     x5, x2, 2
        add     x3, x6, x1, lsl 2
        movi    v31.4s, 0
        add     x4, x3, x5, lsl 4
.L17:
        ldr     q30, [x3], 16
        add     v31.4s, v30.4s, v31.4s
        cmp     x4, x3
        bne     .L17
        addv    s31, v31.4s
        lsl     x3, x5, 2
        fmov    w0, s31
        cmp     x2, x3
        beq     .L14
.L16:
        add     x5, x1, x3
        add     x4, x3, 1
        ldr     w5, [x6, x5, lsl 2]
        add     w0, w0, w5
        cmp     x2, x4
        bls     .L14
        add     x4, x1, x4
        add     x3, x3, 2
        ldr     w4, [x6, x4, lsl 2]
        add     w0, w0, w4
        cmp     x2, x3
        bls     .L14
        add     x1, x1, x3
        ldr     w1, [x6, x1, lsl 2]
        add     w0, w0, w1
.L14:
        ret
.L18:
        mov     w0, 0
        ret
.L19:
        mov     x3, 0
        mov     w0, 0
        b       .L16
