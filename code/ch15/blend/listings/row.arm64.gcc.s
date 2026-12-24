// GCC 16.2.0, arm64
// gcc -std=c17 -O2 -S c/blend.c
row:
        cbz     x3, .L1
        sub     x4, x3, #1
        cmp     x4, 2
        bls     .L6
        lsr     x5, x3, 2
        mov     x4, 0
        movi    v31.4s, 0x4
        lsl     x6, x5, 4
.L4:
        ldr     q0, [x1, x4]
        ldr     q28, [x2, x4]
        add     v29.4s, v0.4s, v0.4s
        shl     v30.4s, v28.4s, 2
        add     v29.4s, v29.4s, v0.4s
        add     v30.4s, v30.4s, v28.4s
        add     v30.4s, v29.4s, v30.4s
        add     v30.4s, v30.4s, v31.4s
        sshr    v30.4s, v30.4s, 3
        str     q30, [x0, x4]
        add     x4, x4, 16
        cmp     x4, x6
        bne     .L4
        lsl     x5, x5, 2
        cmp     x3, x5
        beq     .L1
.L5:
        ldr     w4, [x2, x5, lsl 2]
        ldr     w6, [x1, x5, lsl 2]
        add     w4, w4, w4, lsl 2
        add     w6, w6, w6, lsl 1
        add     w4, w4, w6
        add     w4, w4, 4
        asr     w4, w4, 3
        str     w4, [x0, x5, lsl 2]
        add     x5, x5, 1
        cmp     x3, x5
        bhi     .L5
.L1:
        ret
.L6:
        mov     x5, 0
        b       .L5
