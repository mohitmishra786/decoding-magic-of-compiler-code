// rustc 1.100.1, arm64
// rustc --crate-type=lib --emit=asm -O rust/order.rs
size_like_c_rs:
        mov     w0, #12
        ret
