// Clang 23.1.8, arm64
// clang -std=c17 -O2 -fno-vectorize -fno-unroll-loops -S \
//   c/invariant.c
with_quotient:
        cbz     x1, .LBB1_5
        sdiv    w9, w2, w3
        mov     w8, wzr
        b       .LBB1_3
.LBB1_2:
        subs    x1, x1, #1
        b.eq    .LBB1_6
.LBB1_3:
        ldr     w10, [x0], #4
        cmp     w10, #1
        b.lt    .LBB1_2
        eor     w10, w9, w10
        add     w8, w10, w8
        b       .LBB1_2
.LBB1_5:
        mov     w8, wzr
.LBB1_6:
        mov     w0, w8
        ret
