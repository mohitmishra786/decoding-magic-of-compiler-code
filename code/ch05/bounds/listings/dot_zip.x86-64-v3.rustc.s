# rustc 1.100.1, x86-64-v3
# rustc --crate-type=lib --emit=asm -O -C target-cpu=x86-64-v3 \
#   -C llvm-args=-x86-asm-syntax=intel rust/dot.rs
dot_zip:
        cmp     rsi, rcx
        cmovb   rcx, rsi
        test    rcx, rcx
        je      .LBB3_1
        cmp     rcx, 4
        jae     .LBB3_5
        xor     eax, eax
        xor     esi, esi
        jmp     .LBB3_4
.LBB3_1:
        xor     eax, eax
        ret
.LBB3_5:
        movabs  r8, 2305843009213693920
        cmp     rcx, 32
        jae     .LBB3_7
        xor     esi, esi
        xor     eax, eax
        jmp     .LBB3_11
.LBB3_7:
        mov     rsi, rcx
        and     rsi, r8
        lea     rax, [4*rcx]
        and     rax, -128
        vpxor   xmm0, xmm0, xmm0
        xor     r9d, r9d
        vpxor   xmm1, xmm1, xmm1
        vpxor   xmm2, xmm2, xmm2
        vpxor   xmm3, xmm3, xmm3
.LBB3_8:
        vmovdqu ymm4, ymmword ptr [rdx + r9]
        vmovdqu ymm5, ymmword ptr [rdx + r9 + 32]
        vmovdqu ymm6, ymmword ptr [rdx + r9 + 64]
        vpmulld ymm4, ymm4, ymmword ptr [rdi + r9]
        vmovdqu ymm7, ymmword ptr [rdx + r9 + 96]
        vpmulld ymm5, ymm5, ymmword ptr [rdi + r9 + 32]
        vpaddd  ymm0, ymm4, ymm0
        vpmulld ymm4, ymm6, ymmword ptr [rdi + r9 + 64]
        vpaddd  ymm1, ymm5, ymm1
        vpmulld ymm5, ymm7, ymmword ptr [rdi + r9 + 96]
        vpaddd  ymm2, ymm4, ymm2
        vpaddd  ymm3, ymm5, ymm3
        sub     r9, -128
        cmp     rax, r9
        jne     .LBB3_8
        vpaddd  ymm0, ymm1, ymm0
        vpaddd  ymm0, ymm2, ymm0
        vpaddd  ymm0, ymm3, ymm0
        vextracti128 xmm1, ymm0, 1
        vpaddd  xmm0, xmm0, xmm1
        vpshufd xmm1, xmm0, 238
        vpaddd  xmm0, xmm0, xmm1
        vpshufd xmm1, xmm0, 85
        vpaddd  xmm0, xmm0, xmm1
        vmovd   eax, xmm0
        cmp     rcx, rsi
        je      .LBB3_15
        test    cl, 28
        je      .LBB3_4
.LBB3_11:
        mov     r9, rsi
        add     r8, 28
        mov     rsi, r8
        and     rsi, rcx
        vmovd   xmm0, eax
.LBB3_12:
        vmovdqu xmm1, xmmword ptr [rdx + 4*r9]
        vpmulld xmm1, xmm1, xmmword ptr [rdi + 4*r9]
        vpaddd  xmm0, xmm1, xmm0
        add     r9, 4
        cmp     rsi, r9
        jne     .LBB3_12
        vpshufd xmm1, xmm0, 238
        vpaddd  xmm0, xmm0, xmm1
        vpshufd xmm1, xmm0, 85
        vpaddd  xmm0, xmm0, xmm1
        vmovd   eax, xmm0
        jmp     .LBB3_14
.LBB3_4:
        mov     r8d, dword ptr [rdx + 4*rsi]
        imul    r8d, dword ptr [rdi + 4*rsi]
        inc     rsi
        add     eax, r8d
.LBB3_14:
        cmp     rcx, rsi
        jne     .LBB3_4
.LBB3_15:
        vzeroupper
        ret
