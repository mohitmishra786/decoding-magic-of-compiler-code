// Clang 23.1.8, arm64
// clang -std=c17 -O2 -S c/clones.c
two_files:
        stp     x29, x30, [sp, #-32]!
        stp     x20, x19, [sp, #16]
        mov     x29, sp
        mov     x19, x1
        bl      weight
        mov     w20, w0
        mov     x0, x19
        bl      weight
        add     w0, w0, w20
        ldp     x20, x19, [sp, #16]
        ldp     x29, x30, [sp], #32
        ret
