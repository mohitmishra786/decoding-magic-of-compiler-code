// rustc 1.100.1, arm64
// rustc --crate-type=lib --emit=asm -O rust/div.rs
div_any_rs:
        stp     x29, x30, [sp, #-16]!
        mov     x29, sp
        cbz     w1, .LBB1_3
        cmn     w1, #1
        mov     w8, #-2147483648
        ccmp    w0, w8, #0, eq
        b.eq    .LBB1_4
        sdiv    w0, w0, w1
        ldp     x29, x30, [sp], #16
        ret
.LBB1_3:
        adrp    x0, .Lanon.1
        add     x0, x0, :lo12:.Lanon.1
        bl      panic_const_div_by_zero
        b       .LBB1_5
.LBB1_4:
        adrp    x0, .Lanon.1
        add     x0, x0, :lo12:.Lanon.1
        bl      panic_const_div_overflow
.LBB1_5:
        brk     #0x1
        bl      panic_cannot_unwind
.Lanon.1:
        .xword  .Lanon.0
