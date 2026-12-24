// GCC 16.2.0, arm64
// gcc -std=c17 -O2 -S c/levels.c
by_flag:
        cmp     w2, 0
        ble     .L9
        sub     w4, w2, #1
        cmp     w4, 2
        bls     .L17
        cmp     w3, 0
        lsr     w5, w2, 2
        csetm   w4, ne
        lsr     w6, w2, 2
        lsl     x5, x5, 4
        dup     v31.4s, w4
        mov     x4, 0
        cmtst   v31.4s, v31.4s, v31.4s
.L12:
        ldr     q30, [x0, x4]
        ldr     q29, [x1, x4]
        sub     v28.4s, v30.4s, v29.4s
        add     v29.4s, v30.4s, v29.4s
        bit     v29.16b, v28.16b, v31.16b
        str     q29, [x0, x4]
        add     x4, x4, 16
        cmp     x4, x5
        bne     .L12
        lsl     w5, w6, 2
        cmp     w2, w5
        beq     .L9
.L11:
        ldr     w6, [x0, w5, sxtw 2]
        sxtw    x4, w5
        ldr     w5, [x1, w5, sxtw 2]
        cbz     w3, .L20
        sub     w6, w6, w5
        str     w6, [x0, x4, lsl 2]
        add     x4, x4, 1
        cmp     w2, w4
        ble     .L9
.L16:
        ldr     w6, [x0, x4, lsl 2]
        ldr     w5, [x1, x4, lsl 2]
        sub     w6, w6, w5
        str     w6, [x0, x4, lsl 2]
        add     x4, x4, 1
        cmp     w2, w4
        bgt     .L16
.L9:
        ret
.L20:
        add     w5, w5, w6
        str     w5, [x0, x4, lsl 2]
        add     x4, x4, 1
        cmp     w2, w4
        ble     .L9
.L15:
        ldr     w6, [x0, x4, lsl 2]
        ldr     w5, [x1, x4, lsl 2]
        add     w5, w5, w6
        str     w5, [x0, x4, lsl 2]
        add     x4, x4, 1
        cmp     w2, w4
        bgt     .L15
        ret
.L17:
        mov     w5, 0
        b       .L11
