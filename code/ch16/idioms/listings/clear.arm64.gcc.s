// GCC 16.2.0, arm64
// gcc -std=c17 -O2 -S c/idioms.c
clear:
        cbz     x1, .L1
        lsl     x2, x1, 2
        mov     w1, 0
        b       memset
.L1:
        ret
