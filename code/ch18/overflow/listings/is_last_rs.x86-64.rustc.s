# rustc 1.100.1, x86-64
# rustc --crate-type=lib --emit=asm -O \
#   -C llvm-args=-x86-asm-syntax=intel rust/overflow.rs
is_last_rs:
        cmp     edi, 2147483647
        sete    al
        ret
