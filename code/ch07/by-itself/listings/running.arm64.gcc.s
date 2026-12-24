// GCC 16.2.0, arm64
// gcc -std=c17 -O2 -ftree-parallelize-loops=4 -S c/alone.c
running:
        cmp     w2, 0
        ble     .L11
        movi    v31.2s, #0
        ubfiz   x2, x2, 2, 32
        mov     x3, 0
.L13:
        ldr     s30, [x1, x3]
        fadd    s31, s31, s30
        str     s31, [x0, x3]
        add     x3, x3, 4
        cmp     x2, x3
        bne     .L13
.L11:
        ret
