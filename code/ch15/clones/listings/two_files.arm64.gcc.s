// GCC 16.2.0, arm64
// gcc -std=c17 -O2 -S c/clones.c
two_files:
        stp     x29, x30, [sp, -16]!
        mov     x3, x1
        mov     x29, sp
        ldr     w0, [x0]
        bl      weight.isra.0
        mov     w2, w0
        ldr     w0, [x3]
        bl      weight.isra.0
        add     w0, w2, w0
        ldp     x29, x30, [sp], 16
        ret
