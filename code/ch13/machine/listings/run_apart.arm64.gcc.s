// GCC 16.2.0, arm64
// gcc -std=c17 -O2 -S c/machine.c
run:
        movi    v31.4s, 0
        stp     x29, x30, [sp, -96]!
        mov     x29, sp
        stp     x19, x20, [sp, 16]
        mov     x20, x0
        add     x0, sp, 40
        str     q31, [sp, 40]
        mov     w19, 0
        stp     q31, q31, [x0, 16]
        str     x1, [sp, 32]
        str     xzr, [sp, 88]
.L17:
        sbfiz   x1, x19, 3, 32
        add     x0, x20, x1
        ldrb    w3, [x20, x1]
        ldrb    w2, [x0, 2]
        ldrb    w1, [x0, 1]
        ldrb    w4, [x0, 3]
        ldr     w0, [x0, 4]
        cmp     w3, 4
        beq     .L2
        bhi     .L3
        cmp     w3, 2
        beq     .L4
        cmp     w3, 3
        beq     .L5
        cbz     w3, .L28
        add     x3, sp, 32
        ubfiz   x0, x2, 3, 8
        ubfiz   x4, x4, 3, 8
        add     x2, x3, w1, uxtb 3
        ldr     x0, [x3, x0]
        ldr     x1, [x3, x4]
        bl      checked_add
        tbz     x0, 0, .L15
.L14:
        add     w19, w19, 1
        b       .L17
.L3:
        cmp     w3, 7
        beq     .L8
        bhi     .L9
        cmp     w3, 5
        beq     .L29
        ubfiz   x1, x1, 3, 8
        add     x2, sp, 32
        ldr     x1, [x2, x1]
        cbz     x1, .L14
.L8:
        mov     w19, w0
        b       .L17
.L9:
        mov     x0, -2
        cmp     w3, 8
        bne     .L1
        ubfiz   x1, x1, 3, 8
        add     x0, sp, 32
        ldr     x0, [x0, x1]
.L1:
        ldp     x19, x20, [sp, 16]
        ldp     x29, x30, [sp], 96
        ret
.L4:
        add     x0, sp, 32
        ubfiz   x2, x2, 3, 8
        add     x1, x0, w1, uxtb 3
        ldr     x0, [x0, x2]
        bl      checked_triple
        tbnz    x0, 0, .L14
.L15:
        ldp     x19, x20, [sp, 16]
        mov     x0, -1
        ldp     x29, x30, [sp], 96
        ret
.L29:
        add     x0, sp, 32
        ubfiz   x2, x2, 3, 8
        ubfiz   x4, x4, 3, 8
        ubfiz   x1, x1, 3, 8
        add     w19, w19, 1
        ldr     x3, [x0, x2]
        ldr     x2, [x0, x4]
        cmp     x3, x2
        cset    x2, lt
        str     x2, [x0, x1]
        b       .L17
.L28:
        ubfiz   x1, x1, 3, 8
        add     x2, sp, 32
        sxtw    x0, w0
        add     w19, w19, 1
        str     x0, [x2, x1]
        b       .L17
.L5:
        add     x3, sp, 32
        ubfiz   x2, x2, 3, 8
        ubfiz   x1, x1, 3, 8
        add     w19, w19, 1
        ldr     x0, [x3, x2]
        and     x0, x0, 1
        str     x0, [x3, x1]
        b       .L17
.L2:
        add     x3, sp, 32
        ubfiz   x2, x2, 3, 8
        ubfiz   x1, x1, 3, 8
        add     w19, w19, 1
        ldr     x0, [x3, x2]
        asr     x0, x0, 1
        str     x0, [x3, x1]
        b       .L17
