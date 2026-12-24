// Clang 23.1.8, arm64
// clang -std=c17 -O3 -S c/add.c
add_1024:
        add     x8, x1, #16
        add     x9, x0, #16
        add     x10, x2, #16
        mov     w11, #1024
.LBB2_1:
        ldp     q0, q3, [x10, #-16]
        subs    x11, x11, #8
        ldp     q1, q2, [x8, #-16]
        add     x8, x8, #32
        add     x10, x10, #32
        fadd    v0.4s, v1.4s, v0.4s
        fadd    v1.4s, v2.4s, v3.4s
        stp     q0, q1, [x9, #-16]
        add     x9, x9, #32
        b.ne    .LBB2_1
        ret
