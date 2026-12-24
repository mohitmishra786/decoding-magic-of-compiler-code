// Clang 23.1.8, arm64
// clang -std=c17 -O2 -S c/sum.c
sum_to:
        subs    w8, w0, #1
        b.lt    .LBB0_2
        sub     w9, w0, #2
        umull   x8, w8, w9
        lsl     w9, w0, #1
        add     x8, x9, x8, lsr #1
        sub     w0, w8, #1
        ret
.LBB0_2:
        mov     w0, wzr
        ret
