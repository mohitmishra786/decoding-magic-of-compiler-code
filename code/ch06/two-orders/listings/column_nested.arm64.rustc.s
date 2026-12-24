// rustc 1.100.1, arm64
// rustc --crate-type=lib --emit=asm -O rust/walk.rs
column_nested:
        stp     x29, x30, [sp, #-16]!
        mov     x29, sp
        ldr     x8, [x0, #16]
        cbz     x8, .LBB2_5
        ldr     x10, [x0, #8]
        add     x8, x8, x8, lsl #1
        movi    d0, #0000000000000000
        lsl     x9, x8, #3
        add     x11, x10, #16
        mov     x10, x11
.LBB2_2:
        ldr     x8, [x10], #24
        cmp     x1, x8
        b.hs    .LBB2_6
        ldur    x8, [x11, #-8]
        subs    x9, x9, #24
        mov     x11, x10
        ldr     s1, [x8, x1, lsl #2]
        fadd    s0, s0, s1
        b.ne    .LBB2_2
        ldp     x29, x30, [sp], #16
        ret
.LBB2_5:
        movi    d0, #0000000000000000
        ldp     x29, x30, [sp], #16
        ret
.LBB2_6:
        adrp    x2, .Lanon.4
        add     x2, x2, :lo12:.Lanon.4
        mov     x0, x1
        mov     x1, x8
        bl      panic_bounds_check
.Lanon.4:
        .xword  .Lanon.1
