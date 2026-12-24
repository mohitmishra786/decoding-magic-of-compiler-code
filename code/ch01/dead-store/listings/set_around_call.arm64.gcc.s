// GCC 16.2.0, arm64
// gcc -std=c17 -O2 -S c/dead.c
set_around_call:
        stp     x29, x30, [sp, -32]!
        mov     x29, sp
        str     x19, [sp, 16]
        mov     x19, x0
        mov     w0, 1
        str     w0, [x19]
        bl      report
        mov     w0, 2
        str     w0, [x19]
        ldr     x19, [sp, 16]
        ldp     x29, x30, [sp], 32
        ret
