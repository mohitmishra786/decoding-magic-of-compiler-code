// rustc 1.100.1, arm64
// rustc --crate-type=lib --emit=asm -O rust/poly.rs
polynomial_fused_rs:
        fmov    s1, #3.00000000
        fmov    s2, #1.00000000
        fmov    s3, #2.00000000
        fmul    s1, s0, s1
        fmadd   s2, s0, s3, s2
        fmadd   s0, s1, s0, s2
        ret
