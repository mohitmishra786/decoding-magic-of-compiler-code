// Clang 23.1.8, arm64
// clang -std=c17 -O2 -fopenmp -S c/scale.c
scale:
        sub     sp, sp, #32
        str     x0, [sp, #8]
        adrp    x0, .L__unnamed_1
        add     x0, x0, :lo12:.L__unnamed_1
        str     w1, [sp]
        adrp    x2, scale.omp_outlined
        add     x2, x2, :lo12:scale.omp_outlined
        mov     x3, sp
        add     x4, sp, #8
        add     x5, sp, #4
        mov     w1, #3
        stp     x29, x30, [sp, #16]
        add     x29, sp, #16
        str     s0, [sp, #4]
        bl      __kmpc_fork_call
        ldp     x29, x30, [sp, #16]
        add     sp, sp, #32
        ret
.L__unnamed_1:
        .word   0
        .word   2
        .word   0
        .word   22
        .xword  .L__unnamed_3
