# rustc 1.100.1, x86-64
# rustc --crate-type=lib --emit=asm -O \
#   -C llvm-args=-x86-asm-syntax=intel rust/order.rs
        .set    size_option_rs, size_free_rs
size_free_rs:
        mov     eax, 8
        ret
