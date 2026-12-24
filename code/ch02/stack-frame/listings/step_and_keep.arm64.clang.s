// Clang 23.1.8, arm64
// clang -std=c17 -O2 -S c/frame.c
step_and_keep:
        stp     x29, x30, [sp, #-32]!
        str     x19, [sp, #16]
        mov     x29, sp
        mov     w19, w0
        bl      step
        add     w0, w0, w19
        ldr     x19, [sp, #16]
        ldp     x29, x30, [sp], #32
        ret
