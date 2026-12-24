# rustc 1.100.1, x86-64-v3
# rustc --crate-type=lib --emit=asm -O -C target-cpu=x86-64-v3 \
#   -C llvm-args=-x86-asm-syntax=intel rust/particles.rs
move_arrays_rs:
        cmp     rsi, rcx
        cmovb   rcx, rsi
        test    rcx, rcx
        je      .LBB0_13
        cmp     rcx, 4
        jae     .LBB0_4
        xor     eax, eax
        jmp     .LBB0_3
.LBB0_4:
        movabs  rsi, 2305843009213693920
        cmp     rcx, 32
        jae     .LBB0_6
        xor     eax, eax
        jmp     .LBB0_10
.LBB0_6:
        mov     rax, rcx
        and     rax, rsi
        vbroadcastss ymm1, xmm0
        lea     r8, [4*rcx]
        and     r8, -128
        xor     r9d, r9d
.LBB0_7:
        vmulps  ymm2, ymm1, ymmword ptr [rdx + r9]
        vmulps  ymm3, ymm1, ymmword ptr [rdx + r9 + 32]
        vmulps  ymm4, ymm1, ymmword ptr [rdx + r9 + 64]
        vmulps  ymm5, ymm1, ymmword ptr [rdx + r9 + 96]
        vaddps  ymm2, ymm2, ymmword ptr [rdi + r9]
        vaddps  ymm3, ymm3, ymmword ptr [rdi + r9 + 32]
        vaddps  ymm4, ymm4, ymmword ptr [rdi + r9 + 64]
        vaddps  ymm5, ymm5, ymmword ptr [rdi + r9 + 96]
        vmovups ymmword ptr [rdi + r9], ymm2
        vmovups ymmword ptr [rdi + r9 + 32], ymm3
        vmovups ymmword ptr [rdi + r9 + 64], ymm4
        vmovups ymmword ptr [rdi + r9 + 96], ymm5
        sub     r9, -128
        cmp     r8, r9
        jne     .LBB0_7
        cmp     rcx, rax
        je      .LBB0_13
        test    cl, 28
        je      .LBB0_3
.LBB0_10:
        mov     r8, rax
        add     rsi, 28
        mov     rax, rsi
        and     rax, rcx
        vbroadcastss xmm1, xmm0
.LBB0_11:
        vmulps  xmm2, xmm1, xmmword ptr [rdx + 4*r8]
        vaddps  xmm2, xmm2, xmmword ptr [rdi + 4*r8]
        vmovups xmmword ptr [rdi + 4*r8], xmm2
        add     r8, 4
        cmp     rax, r8
        jne     .LBB0_11
        jmp     .LBB0_12
.LBB0_3:
        vmulss  xmm1, xmm0, dword ptr [rdx + 4*rax]
        vaddss  xmm1, xmm1, dword ptr [rdi + 4*rax]
        vmovss  dword ptr [rdi + 4*rax], xmm1
        inc     rax
.LBB0_12:
        cmp     rcx, rax
        jne     .LBB0_3
.LBB0_13:
        vzeroupper
        ret
