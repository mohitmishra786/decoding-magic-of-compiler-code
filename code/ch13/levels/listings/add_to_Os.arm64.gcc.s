// GCC 16.2.0, arm64
// gcc -std=c17 -Os -S c/levels.c
add_to:
        mov     x3, 0
.L2:
        cmp     w2, w3
        bgt     .L3
        ret
.L3:
        ldr     w4, [x0, x3, lsl 2]
        ldr     w5, [x1, x3, lsl 2]
        add     w4, w4, w5
        str     w4, [x0, x3, lsl 2]
        add     x3, x3, 1
        b       .L2
