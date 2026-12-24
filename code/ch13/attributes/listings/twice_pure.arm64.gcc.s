// GCC 16.2.0, arm64
// gcc -std=c17 -O2 -S c/attributes.c
twice_pure:
        stp     x29, x30, [sp, -16]!
        mov     x29, sp
        bl      look_up_pure
        ldp     x29, x30, [sp], 16
        lsl     w0, w0, 1
        ret
