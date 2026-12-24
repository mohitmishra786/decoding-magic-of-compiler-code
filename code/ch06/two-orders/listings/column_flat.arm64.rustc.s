// rustc 1.100.1, arm64
// rustc --crate-type=lib --emit=asm -O rust/walk.rs
column_flat:
        stp     x29, x30, [sp, #-16]!
        mov     x29, sp
        cbz     x2, .LBB1_6
        udiv    x8, x1, x2
        movi    d0, #0000000000000000
        mul     x8, x8, x2
        cmp     x2, x8
        b.hi    .LBB1_5
        cmp     x3, x2
        b.hs    .LBB1_7
        add     x9, x0, x3, lsl #2
        lsl     x10, x2, #2
.LBB1_4:
        ldr     s1, [x9]
        sub     x8, x8, x2
        add     x9, x9, x10
        cmp     x2, x8
        fadd    s0, s0, s1
        b.ls    .LBB1_4
.LBB1_5:
        ldp     x29, x30, [sp], #16
        ret
.LBB1_6:
        adrp    x0, .Lanon.0
        add     x0, x0, :lo12:.Lanon.0
        adrp    x2, .Lanon.2
        add     x2, x2, :lo12:.Lanon.2
        mov     w1, #55
        bl      panic_fmt
.LBB1_7:
        adrp    x8, .Lanon.3
        add     x8, x8, :lo12:.Lanon.3
        mov     x0, x3
        mov     x1, x2
        mov     x2, x8
        bl      panic_bounds_check
.Lanon.2:
        .xword  .Lanon.1
.Lanon.3:
        .xword  .Lanon.1
