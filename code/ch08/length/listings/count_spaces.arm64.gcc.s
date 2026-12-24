// GCC 16.2.0, arm64
// gcc -std=c17 -O2 -S c/length.c
count_spaces:
        stp     x29, x30, [sp, -32]!
        mov     x29, sp
        str     x19, [sp, 16]
        mov     x19, x0
        bl      strlen
        cbz     x0, .L8
        mov     x3, x0
        sub     x0, x0, #1
        cmp     x0, 14
        bls     .L9
        and     x1, x3, -16
        mov     x2, x19
        movi    v31.4s, 0
        add     x0, x19, x1
        movi    v28.16b, 0x20
.L4:
        ldr     q30, [x2], 16
        cmeq    v30.16b, v30.16b, v28.16b
        sxtl    v29.8h, v30.8b
        sxtl2   v30.8h, v30.16b
        ssubw   v31.4s, v31.4s, v29.4h
        ssubw2  v31.4s, v31.4s, v29.8h
        ssubw   v31.4s, v31.4s, v30.4h
        ssubw2  v31.4s, v31.4s, v30.8h
        cmp     x2, x0
        bne     .L4
        addv    s31, v31.4s
        fmov    w0, s31
        cmp     x1, x3
        beq     .L1
.L6:
        ldrb    w2, [x19, x1]
        add     x1, x1, 1
        cmp     w2, 32
        cinc    w0, w0, eq
        cmp     x3, x1
        bhi     .L6
.L1:
        ldr     x19, [sp, 16]
        ldp     x29, x30, [sp], 32
        ret
.L8:
        ldr     x19, [sp, 16]
        mov     w0, 0
        ldp     x29, x30, [sp], 32
        ret
.L9:
        mov     x1, 0
        mov     w0, 0
        b       .L6
