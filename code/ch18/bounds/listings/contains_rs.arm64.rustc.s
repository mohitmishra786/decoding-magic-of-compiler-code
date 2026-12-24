// rustc 1.100.1, arm64
// rustc --crate-type=lib --emit=asm -O rust/bounds.rs
contains_rs:
        stp     x29, x30, [sp, #-16]!
        mov     x29, sp
        cmp     w0, #40
        b.hi    .LBB0_3
        mov     x9, #1024
        mov     w8, w0
        movk    x9, #16400, lsl #16
        movk    x9, #256, lsl #32
        lsr     x8, x9, x8
        tbz     w8, #0, .LBB0_3
        mov     w0, #1
        ldp     x29, x30, [sp], #16
        ret
.LBB0_3:
        adrp    x2, .Lanon.1
        add     x2, x2, :lo12:.Lanon.1
        mov     w0, #4
        mov     w1, #4
        bl      panic_bounds_check
        brk     #0x1
        bl      panic_cannot_unwind
.Lanon.1:
        .xword  .Lanon.0
