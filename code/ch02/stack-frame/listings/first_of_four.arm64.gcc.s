// GCC 16.2.0, arm64
// gcc -std=c17 -O2 -S c/frame.c
first_of_four:
        stp     x29, x30, [sp, -32]!
        mov     w1, 4
        mov     x29, sp
        add     x0, sp, 16
        bl      fill
        ldr     w0, [sp, 16]
        ldp     x29, x30, [sp], 32
        ret
