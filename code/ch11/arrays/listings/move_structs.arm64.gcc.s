// GCC 16.2.0, arm64
// gcc -std=c17 -O3 -S c/particles.c
move_structs:
        cmp     w1, 0
        ble     .L1
        mov     w2, 32
        umaddl  x1, w1, w2, x0
.L3:
        ldr     s31, [x0, 12]
        ldr     s30, [x0]
        fmul    s31, s0, s31
        fadd    s30, s30, s31
        str     s30, [x0], 32
        cmp     x1, x0
        bne     .L3
.L1:
        ret
