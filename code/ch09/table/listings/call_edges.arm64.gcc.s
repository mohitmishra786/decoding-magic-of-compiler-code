// GCC 16.2.0, arm64
// g++ -std=c++20 -O2 -S cpp/table.cc
call_edges:
        ldr     x1, [x0]
        ldr     x2, [x1, 8]
        adrp    x1, _ZNK5Shape4areaEv
        add     x1, x1, :lo12:_ZNK5Shape4areaEv
        cmp     x2, x1
        bne     .L20
        mov     w0, 1
        ret
.L20:
        stp     x29, x30, [sp, -16]!
        mov     x29, sp
        blr     x2
        ldp     x29, x30, [sp], 16
        add     w0, w0, 1
        ret
