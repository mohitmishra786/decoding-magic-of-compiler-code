// rustc 1.100.1, arm64
// rustc --crate-type=lib --emit=asm -O rust/search.rs
search_rs:
        cbz     x1, .LBB1_6
        cmp     x1, #1
        b.ne    .LBB1_3
        mov     x8, xzr
        b       .LBB1_5
.LBB1_3:
        mov     x8, xzr
.LBB1_4:
        lsr     x9, x1, #1
        add     x10, x9, x8
        sub     x1, x1, x9
        ldr     w11, [x0, x10, lsl #2]
        cmp     w11, w2
        csel    x8, x10, x8, lt
        cmp     x1, #1
        b.hi    .LBB1_4
.LBB1_5:
        ldr     w9, [x0, x8, lsl #2]
        cmp     w9, w2
        cinc    x1, x8, lt
.LBB1_6:
        mov     x0, x1
        ret
