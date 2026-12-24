// rustc 1.100.1, arm64
// rustc --crate-type=lib --emit=asm -O rust/box.rs
through_heap_rs:
        stp     x29, x30, [sp, #-32]!
        str     x19, [sp, #16]
        mov     x29, sp
        mov     w19, w0
        bl      rust_no_alloc_shim_is_unstable_v2
        add     w0, w19, #1
        ldr     x19, [sp, #16]
        ldp     x29, x30, [sp], #32
        ret
