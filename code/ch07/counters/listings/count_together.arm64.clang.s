// Clang 23.1.8, arm64
// clang -std=c17 -O2 -S c/counters.c
count_together:
        cmp     x1, #1
        b.lt    .LBB0_4
        stp     x29, x30, [sp, #-32]!
        stp     x20, x19, [sp, #16]
        mov     x19, x1
        mov     x20, x0
        mov     x29, sp
.LBB0_2:
        mov     w0, #1
        mov     x1, x20
        bl      __aarch64_ldadd8_relax
        subs    x19, x19, #1
        b.ne    .LBB0_2
        ldp     x20, x19, [sp, #16]
        ldp     x29, x30, [sp], #32
.LBB0_4:
        ret
