// Clang 23.1.8, arm64
// clang -std=c17 -O2 -S c/helper.c
weigh_unknown:
        stp     x29, x30, [sp, #-64]!
        cmp     w1, #1
        str     x23, [sp, #16]
        mov     x29, sp
        stp     x22, x21, [sp, #32]
        stp     x20, x19, [sp, #48]
        b.lt    .LBB3_3
        mov     w19, w2
        mov     x21, x0
        mov     w20, wzr
        mov     w22, w1
.LBB3_2:
        ldr     w23, [x21], #4
        mov     w0, w19
        bl      weight_unknown
        madd    w20, w0, w23, w20
        subs    x22, x22, #1
        b.ne    .LBB3_2
        b       .LBB3_4
.LBB3_3:
        mov     w20, wzr
.LBB3_4:
        mov     w0, w20
        ldp     x20, x19, [sp, #48]
        ldp     x22, x21, [sp, #32]
        ldr     x23, [sp, #16]
        ldp     x29, x30, [sp], #64
        ret
