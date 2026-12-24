// rustc 1.100.1, arm64
// rustc --crate-type=lib --emit=asm -O rust/overflow.rs
fits_rs:
        adds    w8, w0, w1
        cset    w9, vc
        cmp     w8, w2
        csel    w0, wzr, w9, gt
        ret
