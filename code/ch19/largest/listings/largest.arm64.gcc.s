// GCC 16.2.0, arm64
// gcc -std=c17 -O2 -S c/largest.c
largest:
        ldr     s0, [x0]
        cmp     x1, 1
        bls     .L1
        add     x2, x0, 4
        add     x1, x0, x1, lsl 2
.L3:
        ldr     s31, [x2], 4
        fcmpe   s31, s0
        fcsel   s0, s31, s0, gt
        cmp     x2, x1
        bne     .L3
.L1:
        ret
