// Clang 23.1.8, arm64
// clang -std=c17 -O2 -S c/frame.c
first_of_four:
        sub     sp, sp, #32
        mov     x0, sp
        mov     w1, #4
        stp     x29, x30, [sp, #16]
        add     x29, sp, #16
        bl      fill
        ldp     x29, x30, [sp, #16]
        ldr     w0, [sp]
        add     sp, sp, #32
        ret
