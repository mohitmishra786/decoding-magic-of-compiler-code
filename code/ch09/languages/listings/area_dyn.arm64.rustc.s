// rustc 1.100.1, arm64
// rustc --crate-type=lib --emit=asm -O rust/shape.rs
area_dyn:
        ldr     x1, [x1, #24]
        br      x1
