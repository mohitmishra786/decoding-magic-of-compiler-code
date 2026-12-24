// Clang 23.1.8, arm64
// clang -std=c17 -O2 -S c/tail.c
call_then_add:
        stp     x29, x30, [sp, #-16]!
        add     w0, w0, #1
        mov     x29, sp
        bl      step
        add     w0, w0, #1
        ldp     x29, x30, [sp], #16
        ret
