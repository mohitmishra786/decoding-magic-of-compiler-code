// Clang 23.1.8, arm64
// clang -std=c17 -O2 -S c/idioms.c
clear:
        cbz     x1, .LBB0_2
        lsl     x2, x1, #2
        mov     w1, wzr
        b       memset
.LBB0_2:
        ret
