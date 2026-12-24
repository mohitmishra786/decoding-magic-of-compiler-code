// rustc 1.100.1, arm64
// rustc --crate-type=lib --emit=asm -O rust/bits.rs
        .set    count_ones_rs, count_by_clear_rs
count_by_clear_rs:
        fmov    s0, w0
        cnt     v0.8b, v0.8b
        addv    b0, v0.8b
        fmov    w0, s0
        ret
