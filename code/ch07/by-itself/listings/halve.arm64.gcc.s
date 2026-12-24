// GCC 16.2.0, arm64
// gcc -std=c17 -O2 -ftree-parallelize-loops=4 -S c/alone.c
halve:
        cmp     w2, 0
        ble     .L7
        sub     w3, w2, #1
        cmp     w3, 398
        bls     .L3
        stp     x29, x30, [sp, -48]!
        mov     w3, 0
        mov     x29, sp
        stp     x0, x1, [sp, 24]
        add     x1, sp, 24
        adrp    x0, halve._loopfn.0
        add     x0, x0, :lo12:halve._loopfn.0
        str     w2, [sp, 40]
        mov     w2, 4
        bl      GOMP_parallel
        ldp     x29, x30, [sp], 48
        ret
.L7:
        ret
.L3:
        ubfiz   x3, x2, 2, 32
        fmov    s31, 5.0e-1
        mov     x2, 0
.L4:
        ldr     s30, [x1, x2]
        fmul    s30, s30, s31
        str     s30, [x0, x2]
        add     x2, x2, 4
        cmp     x2, x3
        bne     .L4
        ret
