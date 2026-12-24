// rustc 1.100.1, arm64
// rustc --crate-type=lib --emit=asm -O rust/overflow.rs
twice_half_rs:
        sbfx    w0, w0, #0, #31
        ret
