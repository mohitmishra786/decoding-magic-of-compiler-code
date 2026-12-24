// Clang 23.1.8, arm64
// clang -std=c17 -O2 -S c/levels.c
add_1024:
        mov     w8, #1024
        add     x9, x0, #16
        add     x10, x1, #16
.LBB1_1:
        ldp     q0, q3, [x9, #-16]
        subs    x8, x8, #8
        ldp     q1, q2, [x10, #-16]
        add     x10, x10, #32
        add     v0.4s, v0.4s, v1.4s
        add     v1.4s, v3.4s, v2.4s
        stp     q0, q1, [x9, #-16]
        add     x9, x9, #32
        b.ne    .LBB1_1
        ret
