// GCC 16.2.0, arm64-sve2
// gcc -std=c17 -O3 -march=armv9-a -S c/add.c
add_apart:
        cmp     w3, 0
        ble     .L9
        mov     x4, 0
        whilelo p7.s, wzr, w3
.L11:
        ld1w    z31.s, p7/z, [x1, x4, lsl 2]
        ld1w    z30.s, p7/z, [x2, x4, lsl 2]
        fadd    z31.s, p7/m, z31.s, z30.s
        st1w    z31.s, p7, [x0, x4, lsl 2]
        incw    x4
        whilelo p7.s, w4, w3
        b.any   .L11
.L9:
        ret
