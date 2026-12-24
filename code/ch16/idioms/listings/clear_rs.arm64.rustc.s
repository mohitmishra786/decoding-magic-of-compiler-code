// rustc 1.100.1, arm64
// rustc --crate-type=lib --emit=asm -O rust/idioms.rs
clear_rs:
        cbz     x1, .LBB0_2
        lsl     x2, x1, #2
        mov     w1, wzr
        b       memset
.LBB0_2:
        ret
