// Clang 23.1.8, arm64
// clang -std=c17 -O2 -S c/late.c
age:
        cbz     x0, .LBB0_2
        ldr     w0, [x0, #4]
        ret
.LBB0_2:
        mov     w0, #-1
        ret
