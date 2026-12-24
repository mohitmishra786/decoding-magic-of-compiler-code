// Clang 23.1.8, arm64
// clang -std=c17 -O3 -S c/helper.c
adjust_there:
        cmp     w1, #1
        b.lt    .LBB1_4
        stp     x29, x30, [sp, #-32]!
        stp     x20, x19, [sp, #16]
        mov     x19, x0
        mov     w20, w1
        mov     x29, sp
.LBB1_2:
        ldr     w0, [x19]
        bl      brighter_there
        subs    x20, x20, #1
        str     w0, [x19], #4
        b.ne    .LBB1_2
        ldp     x20, x19, [sp, #16]
        ldp     x29, x30, [sp], #32
.LBB1_4:
        ret
