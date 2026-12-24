// rustc 1.100.1, arm64
// rustc --crate-type=lib --emit=asm -O rust/shift.rs
bit_rs:
        mov     w8, #1
        cmp     w0, #32
        lsl     w8, w8, w0
        csel    w0, w8, wzr, lo
        ret
