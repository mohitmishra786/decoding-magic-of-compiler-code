# rustc 1.100.1, x86-64-v3
# rustc --crate-type=lib --emit=asm -O -C target-cpu=x86-64-v3 \
#   -C llvm-args=-x86-asm-syntax=intel rust/poly.rs
polynomial_rs:
        vmulss  xmm1, xmm0, dword ptr [rip + .LCPI1_0]
        vmulss  xmm1, xmm0, xmm1
        vaddss  xmm0, xmm0, xmm0
        vaddss  xmm0, xmm0, xmm1
        vaddss  xmm0, xmm0, dword ptr [rip + .LCPI1_1]
        ret
.LCPI1_0:
        .long   0x40400000
.LCPI1_1:
        .long   0x3f800000
