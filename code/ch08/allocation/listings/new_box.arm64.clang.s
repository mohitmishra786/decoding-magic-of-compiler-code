// Clang 23.1.8, arm64
// clang -std=c17 -O2 -S c/box.c
new_box:
        stp     x29, x30, [sp, #-32]!
        str     x19, [sp, #16]
        mov     w19, w0
        mov     w0, #4
        mov     x29, sp
        bl      malloc
        cbz     x0, .LBB1_2
        add     w8, w19, #1
        str     w8, [x0]
.LBB1_2:
        ldr     x19, [sp, #16]
        ldp     x29, x30, [sp], #32
        ret
