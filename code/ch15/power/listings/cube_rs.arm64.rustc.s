// rustc 1.100.1, arm64
// rustc --crate-type=lib --emit=asm -O rust/power.rs
cube_rs:
        mul     w8, w0, w0
        mul     w0, w8, w0
        ret
