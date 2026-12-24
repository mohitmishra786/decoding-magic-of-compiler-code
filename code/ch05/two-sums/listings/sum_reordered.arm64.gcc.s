// GCC 16.2.0, arm64
// gcc -std=c17 -O3 -fopenmp-simd -S c/sum.c
sum_reordered:
        sub     sp, sp, #16
        stp     xzr, xzr, [sp]
        cmp     w1, 0
        ble     .L15
        sub     w2, w1, #1
        cmp     w2, 2
        bls     .L21
        lsr     w3, w1, 2
        mov     x2, x0
        movi    v31.4s, 0
        add     x4, x0, w3, uxtw 4
.L17:
        ldr     q30, [x2], 16
        fadd    v31.4s, v31.4s, v30.4s
        cmp     x2, x4
        bne     .L17
        lsl     w2, w3, 2
        str     q31, [sp]
        cmp     w1, w2
        beq     .L15
.L16:
        ldr     s1, [x0, w2, uxtw 2]
        add     w3, w2, 1
        ldr     s0, [sp]
        fadd    s0, s1, s0
        cmp     w1, w3
        ble     .L25
        add     x0, x0, w2, uxtw 2
        add     w2, w2, 2
        ldr     s29, [x0, 4]
        fadd    s29, s0, s29
        cmp     w1, w2
        ble     .L26
        ldr     s28, [x0, 8]
        fadd    s28, s28, s29
        str     s28, [sp]
.L15:
        ldp     s3, s27, [sp]
        movi    v2.2s, #0
        ldp     s26, s0, [sp, 8]
        add     sp, sp, 16
        fadd    s2, s3, s2
        fadd    s27, s2, s27
        fadd    s27, s27, s26
        fadd    s0, s27, s0
        ret
.L25:
        str     s0, [sp]
        b       .L15
.L26:
        str     s29, [sp]
        b       .L15
.L21:
        mov     w2, 0
        b       .L16
