// rustc 1.100.1, arm64
// rustc --crate-type=lib --emit=asm -O rust/recursion.rs
fibonacci_rs:
        stp     x29, x30, [sp, #-32]!
        stp     x20, x19, [sp, #16]
        mov     x29, sp
        mov     w19, w0
        cmp     w0, #2
        b.hs    .LBB0_2
        add     w0, w19, wzr
        ldp     x20, x19, [sp, #16]
        ldp     x29, x30, [sp], #32
        ret
.LBB0_2:
        mov     w20, wzr
.LBB0_3:
        sub     w0, w19, #1
        bl      fibonacci_rs
        sub     w19, w19, #2
        add     w20, w0, w20
        cmp     w19, #1
        b.hi    .LBB0_3
        add     w0, w19, w20
        ldp     x20, x19, [sp, #16]
        ldp     x29, x30, [sp], #32
        ret
