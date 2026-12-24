// Clang 23.1.8, arm64
// clang -std=c17 -O3 -S c/search.c
binary_branch:
        cmp     w1, #1
        b.lt    .LBB2_4
        mov     w8, wzr
.LBB2_2:
        sub     w9, w1, w8
        add     w9, w8, w9, lsr #1
        ldr     w10, [x0, w9, uxtw #2]
        cmp     w10, w2
        csel    w1, w9, w1, ge
        csinc   w8, w8, w9, ge
        cmp     w8, w1
        b.lt    .LBB2_2
        mov     w0, w8
        ret
.LBB2_4:
        mov     w0, wzr
        ret
