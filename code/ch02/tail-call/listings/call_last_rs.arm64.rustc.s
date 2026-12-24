// rustc 1.100.1, arm64
// rustc --crate-type=lib --emit=asm -O rust/tail.rs
call_last_rs:
        add     w0, w0, #1
        b       step
