// Clang 23.1.8, arm64
// clang -std=c17 -O2 -S c/attributes.c
twice:
        stp     x29, x30, [sp, #-32]!
        stp     x20, x19, [sp, #16]
        mov     x29, sp
        mov     w19, w0
        bl      look_up
        mov     w20, w0
        mov     w0, w19
        bl      look_up
        add     w0, w0, w20
        ldp     x20, x19, [sp, #16]
        ldp     x29, x30, [sp], #32
        ret
