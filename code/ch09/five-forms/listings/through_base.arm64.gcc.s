// GCC 16.2.0, arm64
// g++ -std=c++20 -O2 -S cpp/forms.cc
through_base:
        ldr     x1, [x0]
        ldr     x2, [x1]
        adrp    x1, _ZNK4Rect4areaEv
        add     x1, x1, :lo12:_ZNK4Rect4areaEv
        cmp     x2, x1
        bne     .L13
        ldp     w0, w1, [x0, 8]
        mul     w0, w0, w1
        ret
.L13:
        mov     x16, x2
        br      x16
