// GCC 16.2.0, arm64
// gcc -std=c17 -O2 -S c/tail.c
call_then_add:
        stp     x29, x30, [sp, -16]!
        add     w0, w0, 1
        mov     x29, sp
        bl      step
        ldp     x29, x30, [sp], 16
        add     w0, w0, 1
        ret
