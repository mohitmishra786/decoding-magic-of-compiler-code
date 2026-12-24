// Clang 23.1.8, arm64
// clang -std=c17 -O2 -S c/dead.c
set_around_call:
        stp     x29, x30, [sp, #-32]!
        mov     w8, #1
        str     x19, [sp, #16]
        mov     x29, sp
        mov     x19, x0
        str     w8, [x0]
        bl      report
        mov     w8, #2
        str     w8, [x19]
        ldr     x19, [sp, #16]
        ldp     x29, x30, [sp], #32
        ret
