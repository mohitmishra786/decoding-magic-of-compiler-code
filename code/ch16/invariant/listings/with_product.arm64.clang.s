// Clang 23.1.8, arm64
// clang -std=c17 -O2 -fno-vectorize -fno-unroll-loops -S \
//   c/invariant.c
with_product:
        cbz     x1, .LBB0_4
        mul     w9, w3, w2
        mov     w8, wzr
.LBB0_2:
        ldr     w10, [x0], #4
        eor     w11, w10, w9
        cmp     w10, #0
        csel    w10, w11, wzr, gt
        subs    x1, x1, #1
        add     w8, w10, w8
        b.ne    .LBB0_2
        mov     w0, w8
        ret
.LBB0_4:
        mov     w8, wzr
        mov     w0, w8
        ret
