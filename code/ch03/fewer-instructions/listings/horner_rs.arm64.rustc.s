// rustc 1.100.1, arm64
// rustc --crate-type=lib --emit=asm -O rust/poly.rs
horner_rs:
        movi    d1, #0000000000000000
        ldp     d3, d2, [x0, #48]
        fmul    d1, d0, d1
        fadd    d1, d1, d2
        fmul    d1, d0, d1
        fadd    d1, d1, d3
        ldp     d3, d2, [x0, #32]
        fmul    d1, d0, d1
        fadd    d1, d1, d2
        fmul    d1, d0, d1
        fadd    d1, d1, d3
        ldp     d3, d2, [x0, #16]
        fmul    d1, d0, d1
        fadd    d1, d1, d2
        fmul    d1, d0, d1
        fadd    d1, d1, d3
        ldp     d3, d2, [x0]
        fmul    d1, d0, d1
        fadd    d1, d1, d2
        fmul    d0, d0, d1
        fadd    d0, d0, d3
        ret
