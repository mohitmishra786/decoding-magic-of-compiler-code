# rustc 1.100.1, x86-64
# rustc --crate-type=lib --emit=asm -O \
#   -C llvm-args=-x86-asm-syntax=intel rust/overflow.rs
twice_half_rs:
        lea     eax, [rdi + rdi]
        sar     eax
        ret
