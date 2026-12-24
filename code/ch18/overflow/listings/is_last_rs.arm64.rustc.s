// rustc 1.100.1, arm64
// rustc --crate-type=lib --emit=asm -O rust/overflow.rs
is_last_rs:
        mov     w8, #2147483647
        cmp     w0, w8
        cset    w0, eq
        ret
