// GCC 16.2.0, arm64
// gcc -std=c17 -O2 -S c/copy.c
copy_usually_16:
        mov     x3, x0
        cmp     x2, 16
        bne     .L5
        ldp     x0, x1, [x1]
        stp     x0, x1, [x3]
        ret
.L5:
        b       memcpy
