// Clang 23.1.8, arm64
// clang -std=c17 -O2 -S c/pick.c
value_or:
        mov     x8, x0
        mov     w0, w1
        cbz     x8, .LBB2_2
        ldr     w0, [x8]
.LBB2_2:
        ret
