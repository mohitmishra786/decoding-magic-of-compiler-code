// GCC 16.2.0, arm64
// gcc -std=c17 -O2 -S whole/together.c
run:
        movi    v31.4s, 0
        sub     sp, sp, #64
        add     x2, sp, 8
        str     q31, [sp, 8]
        stp     q31, q31, [x2, 16]
        str     x1, [sp]
        mov     w1, 0
        str     xzr, [sp, 56]
.L33:
        add     w6, w1, 1
        sbfiz   x1, x1, 3, 32
        add     x2, x0, x1
        ldrb    w3, [x0, x1]
        ldrb    w4, [x2, 1]
        ldrb    w5, [x2, 2]
        ldrb    w7, [x2, 3]
        ldr     w1, [x2, 4]
        cmp     w3, 4
        beq     .L13
        bhi     .L14
        cmp     w3, 2
        beq     .L15
        cmp     w3, 3
        beq     .L16
        cbz     w3, .L42
        ubfiz   x5, x5, 3, 8
        ubfiz   x7, x7, 3, 8
        ubfiz   x4, x4, 3, 8
        ldr     x1, [sp, x5]
        ldr     x3, [sp, x7]
        adds    x1, x1, x3
        str     x1, [sp, x4]
        bvs     .L28
.L25:
        mov     w1, w6
        b       .L33
.L14:
        cmp     w3, 7
        beq     .L33
        bhi     .L20
        cmp     w3, 5
        beq     .L43
        ubfiz   x4, x4, 3, 8
        ldr     x2, [sp, x4]
        cmp     x2, 0
        csel    w1, w1, w6, ne
        b       .L33
.L42:
        ubfiz   x4, x4, 3, 8
        sxtw    x1, w1
        str     x1, [sp, x4]
        mov     w1, w6
        b       .L33
.L43:
        ubfiz   x5, x5, 3, 8
        ubfiz   x7, x7, 3, 8
        ubfiz   x4, x4, 3, 8
        mov     w1, w6
        ldr     x2, [sp, x7]
        ldr     x3, [sp, x5]
        cmp     x3, x2
        cset    x2, lt
        str     x2, [sp, x4]
        b       .L33
.L15:
        ubfiz   x5, x5, 3, 8
        ldr     x3, [sp, x5]
        asr     x5, x3, 63
        lsl     x1, x3, 1
        adds    x1, x1, x3
        extr    x7, x5, x3, 63
        adc     x5, x5, x7
        cmp     x5, x1, asr 63
        bne     .L28
        ubfiz   x4, x4, 3, 8
        adds    x1, x1, 1
        str     x1, [sp, x4]
        bvc     .L25
.L28:
        mov     x0, -1
.L12:
        add     sp, sp, 64
        ret
.L20:
        mov     x0, -2
        cmp     w3, 8
        bne     .L12
        ubfiz   x4, x4, 3, 8
        ldr     x0, [sp, x4]
        add     sp, sp, 64
        ret
.L13:
        ubfiz   x5, x5, 3, 8
        ubfiz   x4, x4, 3, 8
        ldr     x1, [sp, x5]
        asr     x1, x1, 1
        str     x1, [sp, x4]
        mov     w1, w6
        b       .L33
.L16:
        ubfiz   x5, x5, 3, 8
        ubfiz   x4, x4, 3, 8
        ldr     x1, [sp, x5]
        and     x1, x1, 1
        str     x1, [sp, x4]
        mov     w1, w6
        b       .L33
