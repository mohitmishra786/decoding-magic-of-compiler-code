// rustc 1.100.1, arm64
// rustc --crate-type=lib --emit=asm -O rust/shape.rs
area_of_rect:
        ldp     w8, w9, [x0]
        mul     w0, w9, w8
        ret
