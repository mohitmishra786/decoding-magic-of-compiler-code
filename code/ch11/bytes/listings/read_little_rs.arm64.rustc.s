// rustc 1.100.1, arm64
// rustc --crate-type=lib --emit=asm -O rust/bytes.rs
read_little_rs:
        ldr     w0, [x0]
        ret
