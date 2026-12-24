# rustc 1.100.1, x86-64
# rustc --crate-type=lib --emit=asm -O \
#   -C llvm-args=-x86-asm-syntax=intel rust/order.rs
size_like_c_rs:
        mov     eax, 12
        ret
