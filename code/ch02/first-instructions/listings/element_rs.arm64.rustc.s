// rustc 1.100.1, arm64
// rustc --crate-type=lib --emit=asm -O rust/ops.rs
element_rs:
        stp     x29, x30, [sp, #-16]!
        mov     x29, sp
        cmp     x2, x1
        b.hs    .LBB0_2
        ldr     w0, [x0, x2, lsl #2]
        ldp     x29, x30, [sp], #16
        ret
.LBB0_2:
        adrp    x8, .Lanon.1
        add     x8, x8, :lo12:.Lanon.1
        mov     x0, x2
        mov     x2, x8
        bl      panic_bounds_check
        brk     #0x1
        bl      panic_cannot_unwind
.Lanon.1:
        .xword  .Lanon.0
