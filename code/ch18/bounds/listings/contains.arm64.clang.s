// Clang 23.1.8, arm64
// clang -std=c17 -O2 -S c/bounds.c
contains:
        adrp    x8, codes
        dup     v0.4s, w0
        ldr     q1, [x8, :lo12:codes]
        cmeq    v0.4s, v1.4s, v0.4s
        addp    d0, v0.2d
        fmov    x8, d0
        cbz     x8, .LBB0_2
        mov     w0, #1
        ret
.LBB0_2:
        adrp    x8, codes+16
        ldr     w8, [x8, :lo12:codes+16]
        cmp     w8, w0
        cset    w0, eq
        ret
