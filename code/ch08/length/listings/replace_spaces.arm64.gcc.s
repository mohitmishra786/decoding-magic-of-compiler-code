// GCC 16.2.0, arm64
// gcc -std=c17 -O2 -S c/length.c
replace_spaces:
        stp     x29, x30, [sp, -48]!
        mov     x29, sp
        stp     x19, x20, [sp, 16]
        mov     x20, x0
        mov     x19, 0
        mov     x0, x20
        str     x21, [sp, 32]
        mov     w21, 95
        bl      strlen
        cmp     x0, x19
        bls     .L19
.L17:
        ldrb    w0, [x20, x19]
        cmp     w0, 32
        beq     .L20
        add     x19, x19, 1
.L21:
        mov     x0, x20
        bl      strlen
        cmp     x0, x19
        bhi     .L17
.L19:
        ldr     x21, [sp, 32]
        ldp     x19, x20, [sp, 16]
        ldp     x29, x30, [sp], 48
        ret
.L20:
        strb    w21, [x20, x19]
        add     x19, x19, 1
        b       .L21
