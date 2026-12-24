// rustc 1.100.1, arm64
// rustc --crate-type=lib --emit=asm -O rust/order.rs
        .set    size_option_rs, size_free_rs
size_free_rs:
        mov     w0, #8
        ret
