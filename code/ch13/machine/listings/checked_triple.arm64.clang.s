// Clang 23.1.8, arm64
// clang -std=c17 -O2 -S c/checked.c
checked_triple:
        mov     w8, #3
        smulh   x9, x0, x8
        add     x8, x0, x0, lsl #1
        str     x8, [x1]
        cmp     x9, x8, asr #63
        b.eq    .LBB1_2
        mov     w0, wzr
        ret
.LBB1_2:
        adds    x8, x8, #1
        cset    w0, vc
        str     x8, [x1]
        ret
