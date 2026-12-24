// GCC 16.2.0, arm64
// gcc -std=c17 -O2 -S c/counters.c
count_together:
        cmp     x1, 0
        ble     .L6
        stp     x29, x30, [sp, -48]!
        mov     x29, sp
        stp     x19, x20, [sp, 16]
        mov     x20, x1
        mov     x19, 0
        str     x21, [sp, 32]
        mov     x21, x0
.L3:
        mov     x1, x21
        mov     x0, 1
        add     x19, x19, 1
        bl      __aarch64_ldadd8_relax
        cmp     x20, x19
        bne     .L3
        ldr     x21, [sp, 32]
        ldp     x19, x20, [sp, 16]
        ldp     x29, x30, [sp], 48
        ret
.L6:
        ret
