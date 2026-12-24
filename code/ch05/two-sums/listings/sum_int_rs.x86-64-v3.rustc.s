# rustc 1.100.1, x86-64-v3
# rustc --crate-type=lib --emit=asm -O -C target-cpu=x86-64-v3 \
#   -C llvm-args=-x86-asm-syntax=intel rust/sum.rs
sum_int_rs:
        test    rsi, rsi
        je      .LBB1_1
        cmp     rsi, 4
        jae     .LBB1_5
        xor     ecx, ecx
        xor     eax, eax
        jmp     .LBB1_4
.LBB1_1:
        xor     eax, eax
        ret
.LBB1_5:
        cmp     rsi, 32
        jae     .LBB1_7
        xor     ecx, ecx
        xor     eax, eax
        jmp     .LBB1_11
.LBB1_7:
        mov     rcx, rsi
        and     rcx, -32
        vpxor   xmm0, xmm0, xmm0
        xor     eax, eax
        vpxor   xmm1, xmm1, xmm1
        vpxor   xmm2, xmm2, xmm2
        vpxor   xmm3, xmm3, xmm3
.LBB1_8:
        vpaddd  ymm0, ymm0, ymmword ptr [rdi + 4*rax]
        vpaddd  ymm1, ymm1, ymmword ptr [rdi + 4*rax + 32]
        vpaddd  ymm2, ymm2, ymmword ptr [rdi + 4*rax + 64]
        vpaddd  ymm3, ymm3, ymmword ptr [rdi + 4*rax + 96]
        add     rax, 32
        cmp     rcx, rax
        jne     .LBB1_8
        vpaddd  ymm0, ymm1, ymm0
        vpaddd  ymm1, ymm3, ymm2
        vpaddd  ymm0, ymm1, ymm0
        vextracti128 xmm1, ymm0, 1
        vpaddd  xmm0, xmm0, xmm1
        vpshufd xmm1, xmm0, 238
        vpaddd  xmm0, xmm0, xmm1
        vpshufd xmm1, xmm0, 85
        vpaddd  xmm0, xmm0, xmm1
        vmovd   eax, xmm0
        cmp     rsi, rcx
        je      .LBB1_15
        test    sil, 28
        je      .LBB1_4
.LBB1_11:
        mov     rdx, rcx
        mov     rcx, rsi
        and     rcx, -4
        vmovd   xmm0, eax
.LBB1_12:
        vpaddd  xmm0, xmm0, xmmword ptr [rdi + 4*rdx]
        add     rdx, 4
        cmp     rcx, rdx
        jne     .LBB1_12
        vpshufd xmm1, xmm0, 238
        vpaddd  xmm0, xmm0, xmm1
        vpshufd xmm1, xmm0, 85
        vpaddd  xmm0, xmm0, xmm1
        vmovd   eax, xmm0
        jmp     .LBB1_14
.LBB1_4:
        add     eax, dword ptr [rdi + 4*rcx]
        inc     rcx
.LBB1_14:
        cmp     rsi, rcx
        jne     .LBB1_4
.LBB1_15:
        vzeroupper
        ret
