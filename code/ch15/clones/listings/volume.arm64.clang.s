// Clang 23.1.8, arm64
// clang -std=c17 -O2 -S c/clones.c
volume:
        stp     x29, x30, [sp, #-16]!
        mov     x29, sp
        bl      power
        add     w0, w0, #1
        ldp     x29, x30, [sp], #16
        ret
