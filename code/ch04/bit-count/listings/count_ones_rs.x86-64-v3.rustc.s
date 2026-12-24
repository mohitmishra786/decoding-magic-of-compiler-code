# rustc 1.100.1, x86-64-v3
# rustc --crate-type=lib --emit=asm -O -C target-cpu=x86-64-v3 \
#   -C llvm-args=-x86-asm-syntax=intel rust/bits.rs
        .set    count_ones_rs, count_by_clear_rs
count_by_clear_rs:
        popcnt  eax, edi
        ret
