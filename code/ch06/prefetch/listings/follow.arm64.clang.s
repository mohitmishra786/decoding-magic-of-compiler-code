// Clang 23.1.8, arm64
// clang -std=c17 -O2 -S c/gather.c
follow:
        mov     x8, x0
        cmp     w2, #1
        mov     w0, w1
        b.lt    .LBB2_2
.LBB2_1:
        ldr     w0, [x8, x0, lsl #2]
        subs    w2, w2, #1
        b.ne    .LBB2_1
.LBB2_2:
        ret
