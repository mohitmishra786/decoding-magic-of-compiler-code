// GCC 16.2.0, arm64
// gcc -std=c17 -O2 -S c/attributes.c
twice:
        stp     x29, x30, [sp, -32]!
        mov     x29, sp
        stp     x19, x20, [sp, 16]
        mov     w20, w0
        bl      look_up
        mov     w19, w0
        mov     w0, w20
        bl      look_up
        add     w0, w19, w0
        ldp     x19, x20, [sp, 16]
        ldp     x29, x30, [sp], 32
        ret
