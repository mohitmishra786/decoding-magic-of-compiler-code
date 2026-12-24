// rustc 1.100.1, arm64
// rustc --crate-type=lib --emit=asm -O rust/add.rs
add_twice_rs:
        ldr     w8, [x0]
        ldr     w9, [x2]
        ldr     w10, [x1]
        add     w8, w9, w8
        add     w9, w10, w9
        str     w8, [x0]
        str     w9, [x1]
        ret
