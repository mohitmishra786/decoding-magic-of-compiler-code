// rustc 1.100.1, arm64
// rustc --crate-type=lib --emit=asm -O rust/poly.rs
polynomial_rs:
        fmov    s1, #3.00000000
        fadd    s2, s0, s0
        fmul    s1, s0, s1
        fmul    s0, s0, s1
        fmov    s1, #1.00000000
        fadd    s0, s2, s0
        fadd    s0, s0, s1
        ret
