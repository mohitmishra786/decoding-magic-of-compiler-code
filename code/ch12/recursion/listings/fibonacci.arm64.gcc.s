// GCC 16.2.0, arm64
// gcc -std=c17 -O2 -S c/recursion.c
fibonacci:
        stp     x29, x30, [sp, -176]!
        mov     x29, sp
        stp     x23, x24, [sp, 48]
        mov     w24, w0
        cmp     w0, 1
        bls     .L54
        sub     w0, w0, #1
        stp     x19, x20, [sp, 16]
        and     w20, w0, -2
        stp     x21, x22, [sp, 32]
        mov     w23, 0
        mov     w21, w0
        stp     x27, x28, [sp, 80]
        sub     w28, w24, w20
        cmp     w28, w24
        beq     .L64
.L20:
        sub     w24, w24, #2
        stp     x25, x26, [sp, 64]
        and     w26, w24, -2
        mov     w3, w28
        sub     w28, w0, w26
        mov     w20, 0
        str     w23, [sp, 132]
.L26:
        sub     w27, w21, #1
        cmp     w28, w21
        beq     .L65
        sub     w21, w21, #2
        mov     w2, w20
        and     w26, w21, -2
        mov     w4, w28
        sub     w26, w27, w26
        mov     w5, w24
        mov     w24, 0
.L30:
        sub     w25, w27, #1
        cmp     w26, w27
        beq     .L66
        sub     w27, w27, #2
        stp     w24, w26, [sp, 136]
        and     w1, w27, -2
        mov     w22, 0
        sub     w24, w25, w1
.L34:
        sub     w20, w25, #1
        cmp     w24, w25
        beq     .L67
        sub     w25, w25, #2
        stp     w24, w27, [sp, 160]
        and     w28, w25, -2
        mov     w24, w21
        sub     w0, w20, w28
        mov     w1, 0
        stp     w2, w22, [sp, 144]
        stp     w3, w4, [sp, 152]
        stp     w25, w5, [sp, 168]
.L38:
        sub     w19, w20, #1
        cmp     w0, w20
        beq     .L68
        sub     w20, w20, #2
        mov     w25, 0
        and     w21, w20, -2
        stp     w0, w20, [sp, 124]
        sub     w21, w19, w21
        stp     w21, w1, [sp, 116]
.L42:
        ldr     w0, [sp, 116]
        sub     w27, w19, #1
        cmp     w19, w0
        beq     .L69
        sub     w19, w19, #2
        mov     w22, w27
        and     w21, w19, -2
        mov     w20, 0
        sub     w21, w27, w21
        str     w19, [sp, 112]
.L46:
        sub     w23, w22, #1
        cmp     w22, w21
        beq     .L70
        sub     w22, w22, #2
        mov     w28, w23
        and     w27, w22, -2
        mov     w0, 0
        sub     w27, w23, w27
        str     w20, [sp, 108]
.L50:
        sub     w19, w28, #1
        cmp     w28, w27
        beq     .L71
        sub     w20, w0, #2
        mov     w26, w19
        mov     w23, 0
.L52:
        sub     w0, w26, #1
        sub     w26, w26, #2
        bl      fibonacci
        add     w23, w23, w0
        cmp     w26, 1
        bhi     .L52
        sub     w1, w28, #3
        add     w0, w23, w20
        sub     w28, w28, #2
        neg     w1, w1, lsr 1
        add     w1, w19, w1, lsl 1
        add     w0, w0, w1
        cmp     w28, 1
        bne     .L50
        ldr     w20, [sp, 108]
        add     w20, w20, 1
        b       .L48
.L71:
        ldr     w20, [sp, 108]
        add     w0, w0, w19
.L48:
        add     w20, w20, w0
        cmp     w22, 1
        bhi     .L46
        ldr     w19, [sp, 112]
        mov     w28, w20
        add     w25, w25, w22
        b       .L44
.L70:
        ldr     w19, [sp, 112]
        add     w28, w20, w23
.L44:
        add     w25, w25, w28
        cmp     w19, 1
        bhi     .L42
        ldp     w1, w0, [sp, 120]
        mov     w28, w25
        ldr     w20, [sp, 128]
        add     w1, w1, w19
        b       .L40
.L69:
        ldp     w1, w0, [sp, 120]
        add     w28, w25, w27
        ldr     w20, [sp, 128]
.L40:
        add     w1, w1, w28
        cmp     w20, 1
        bhi     .L38
        ldp     w2, w22, [sp, 144]
        mov     w21, w24
        ldp     w3, w4, [sp, 152]
        mov     w23, w1
        ldp     w24, w27, [sp, 160]
        add     w22, w22, w20
        ldp     w25, w5, [sp, 168]
.L36:
        add     w22, w22, w23
        cmp     w25, 1
        bhi     .L34
        ldp     w24, w26, [sp, 136]
        mov     w23, w22
        add     w24, w24, w25
        b       .L32
.L68:
        mov     w21, w24
        add     w23, w1, w19
        ldp     w2, w22, [sp, 144]
        ldp     w3, w4, [sp, 152]
        ldp     w24, w27, [sp, 160]
        ldp     w25, w5, [sp, 168]
        b       .L36
.L67:
        ldp     w24, w26, [sp, 136]
        add     w23, w22, w20
.L32:
        add     w24, w24, w23
        cmp     w27, 1
        bhi     .L30
        mov     w23, w24
        mov     w28, w4
        mov     w24, w5
        add     w20, w2, w27
        b       .L28
.L66:
        add     w23, w24, w25
        mov     w20, w2
        mov     w28, w4
        mov     w24, w5
.L28:
        add     w20, w20, w23
        cmp     w21, 1
        bhi     .L26
        ldr     w23, [sp, 132]
        mov     w19, w20
        mov     w28, w3
        add     w23, w23, w21
        add     w23, w23, w19
        cmp     w24, 1
        bhi     .L72
.L55:
        add     w24, w24, w23
        ldp     x19, x20, [sp, 16]
        mov     w0, w24
        ldp     x21, x22, [sp, 32]
        ldp     x25, x26, [sp, 64]
        ldp     x27, x28, [sp, 80]
        ldp     x23, x24, [sp, 48]
        ldp     x29, x30, [sp], 176
        ret
.L65:
        ldr     w23, [sp, 132]
        add     w19, w20, w27
        mov     w28, w3
        add     w23, w23, w19
        cmp     w24, 1
        bls     .L55
.L72:
        sub     w0, w24, #1
        ldp     x25, x26, [sp, 64]
        mov     w21, w0
        cmp     w28, w24
        bne     .L20
.L64:
        ldp     x19, x20, [sp, 16]
        add     w24, w0, w23
        ldp     x21, x22, [sp, 32]
        ldp     x27, x28, [sp, 80]
.L54:
        mov     w0, w24
        ldp     x23, x24, [sp, 48]
        ldp     x29, x30, [sp], 176
        ret
