// rustc 1.100.1, arm64
// rustc --crate-type=lib --emit=asm -O rust/div.rs
div13_rs:
        mov     w8, #60495
        movk    w8, #20164, lsl #16
        smull   x8, w0, w8
        asr     x9, x8, #34
        add     x0, x9, x8, lsr #63
        ret
