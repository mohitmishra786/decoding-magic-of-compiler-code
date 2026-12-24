// rustc 1.100.1, arm64
// rustc --crate-type=lib --emit=asm -O rust/sum.rs
sum_to_rs:
        cmp     w0, #1
        b.lt    .LBB0_3
        b.ne    .LBB0_4
        add     w0, wzr, w0
        ret
.LBB0_3:
        mov     w0, wzr
        ret
.LBB0_4:
        sub     w8, w0, #2
        sub     w9, w0, #3
        umull   x9, w8, w9
        lsl     w8, w8, #1
        add     x8, x8, x9, lsr #1
        add     w8, w8, #1
        add     w0, w8, w0
        ret
