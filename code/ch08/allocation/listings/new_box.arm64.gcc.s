// GCC 16.2.0, arm64
// gcc -std=c17 -O2 -S c/box.c
new_box:
        stp     x29, x30, [sp, -32]!
        mov     x29, sp
        str     x19, [sp, 16]
        mov     w19, w0
        mov     x0, 4
        bl      malloc
        cbz     x0, .L3
        add     w1, w19, 1
        str     w1, [x0]
.L3:
        ldr     x19, [sp, 16]
        ldp     x29, x30, [sp], 32
        ret
