// GCC 16.2.0, arm64
// g++ -std=c++20 -O2 -S cpp/closed.cc
area_variant:
        ldrb    w1, [x0, 8]
        cmp     x1, 1
        beq     .L2
        cmp     x1, 2
        bne     .L6
        ldr     w0, [x0]
        ret
.L6:
        ldp     w0, w1, [x0]
        mul     w0, w0, w1
        ret
.L2:
        ldr     w0, [x0]
        mul     w0, w0, w0
        ret
