// Clang 23.1.8, arm64
// clang++ -std=c++20 -O2 -S cpp/table.cc
call_edges:
        stp     x29, x30, [sp, #-16]!
        mov     x29, sp
        ldr     x8, [x0]
        ldr     x8, [x8, #8]
        blr     x8
        add     w0, w0, #1
        ldp     x29, x30, [sp], #16
        ret
