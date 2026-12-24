# rustc 1.100.1, x86-64
# rustc --crate-type=lib --emit=asm -O \
#   -C llvm-args=-x86-asm-syntax=intel rust/poly.rs
horner_rs:
        xorpd   xmm1, xmm1
        mulsd   xmm1, xmm0
        addsd   xmm1, qword ptr [rdi + 56]
        mulsd   xmm1, xmm0
        addsd   xmm1, qword ptr [rdi + 48]
        mulsd   xmm1, xmm0
        addsd   xmm1, qword ptr [rdi + 40]
        mulsd   xmm1, xmm0
        addsd   xmm1, qword ptr [rdi + 32]
        mulsd   xmm1, xmm0
        addsd   xmm1, qword ptr [rdi + 24]
        mulsd   xmm1, xmm0
        addsd   xmm1, qword ptr [rdi + 16]
        mulsd   xmm1, xmm0
        addsd   xmm1, qword ptr [rdi + 8]
        mulsd   xmm0, xmm1
        addsd   xmm0, qword ptr [rdi]
        ret
