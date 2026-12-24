// Clang 23.1.8, arm64
// clang++ -std=c++20 -O2 -S cpp/closed.cc
area_variant:
        ldrb    w9, [x0, #8]
        mov     x8, x0
        ldr     w0, [x0]
        cmp     w9, #2
        b.eq    .LBB0_3
        cmp     w9, #1
        b.ne    .LBB0_4
        mul     w0, w0, w0
.LBB0_3:
        ret
.LBB0_4:
        ldr     w8, [x8, #4]
        mul     w0, w8, w0
        ret
