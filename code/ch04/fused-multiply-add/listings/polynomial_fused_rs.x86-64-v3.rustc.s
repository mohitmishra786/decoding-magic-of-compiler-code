# rustc 1.100.1, x86-64-v3
# rustc --crate-type=lib --emit=asm -O -C target-cpu=x86-64-v3 \
#   -C llvm-args=-x86-asm-syntax=intel rust/poly.rs
polynomial_fused_rs:
        vmulss  xmm1, xmm0, dword ptr [rip + .LCPI0_0]
        vmovss  xmm2, dword ptr [rip + .LCPI0_1]
        vfmadd213ss xmm2, xmm0, dword ptr [rip + .LCPI0_2]
        vfmadd213ss xmm0, xmm1, xmm2
        ret
.LCPI0_0:
        .long   0x40400000
.LCPI0_1:
        .long   0x40000000
.LCPI0_2:
        .long   0x3f800000
