// Clang 23.1.8, arm64
// clang -std=c17 -O2 -S c/recursion.c
fibonacci:
        stp     x29, x30, [sp, #-32]!
        stp     x20, x19, [sp, #16]
        mov     w19, w0
        cmp     w0, #2
        mov     x29, sp
        b.hs    .LBB2_2
        mov     w20, wzr
        b       .LBB2_4
.LBB2_2:
        mov     w20, wzr
.LBB2_3:
        sub     w0, w19, #1
        bl      fibonacci
        sub     w19, w19, #2
        add     w20, w0, w20
        cmp     w19, #1
        b.hi    .LBB2_3
.LBB2_4:
        add     w0, w19, w20
        ldp     x20, x19, [sp, #16]
        ldp     x29, x30, [sp], #32
        ret
