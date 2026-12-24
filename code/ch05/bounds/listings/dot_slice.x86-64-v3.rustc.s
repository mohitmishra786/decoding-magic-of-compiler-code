# rustc 1.100.1, x86-64-v3
# rustc --crate-type=lib --emit=asm -O -C target-cpu=x86-64-v3 \
#   -C llvm-args=-x86-asm-syntax=intel rust/dot.rs
dot_slice:
        push    rax
        cmp     r8, rsi
        ja      .LBB2_18
        cmp     r8, rcx
        ja      .LBB2_19
        test    r8, r8
        je      .LBB2_3
        cmp     r8, 4
        jae     .LBB2_7
        xor     eax, eax
        xor     ecx, ecx
        jmp     .LBB2_6
.LBB2_3:
        xor     eax, eax
        pop     rcx
        ret
.LBB2_7:
        cmp     r8, 32
        jae     .LBB2_9
        xor     ecx, ecx
        xor     eax, eax
        jmp     .LBB2_13
.LBB2_9:
        mov     rcx, r8
        and     rcx, -32
        vpxor   xmm0, xmm0, xmm0
        xor     eax, eax
        vpxor   xmm1, xmm1, xmm1
        vpxor   xmm2, xmm2, xmm2
        vpxor   xmm3, xmm3, xmm3
.LBB2_10:
        vmovdqu ymm4, ymmword ptr [rdx + 4*rax]
        vmovdqu ymm5, ymmword ptr [rdx + 4*rax + 32]
        vmovdqu ymm6, ymmword ptr [rdx + 4*rax + 64]
        vpmulld ymm4, ymm4, ymmword ptr [rdi + 4*rax]
        vmovdqu ymm7, ymmword ptr [rdx + 4*rax + 96]
        vpmulld ymm5, ymm5, ymmword ptr [rdi + 4*rax + 32]
        vpaddd  ymm0, ymm4, ymm0
        vpmulld ymm4, ymm6, ymmword ptr [rdi + 4*rax + 64]
        vpaddd  ymm1, ymm5, ymm1
        vpmulld ymm5, ymm7, ymmword ptr [rdi + 4*rax + 96]
        vpaddd  ymm2, ymm4, ymm2
        vpaddd  ymm3, ymm5, ymm3
        add     rax, 32
        cmp     rcx, rax
        jne     .LBB2_10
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
        cmp     r8, rcx
        je      .LBB2_17
        test    r8b, 28
        je      .LBB2_6
.LBB2_13:
        mov     rsi, rcx
        mov     rcx, r8
        and     rcx, -4
        vmovd   xmm0, eax
.LBB2_14:
        vmovdqu xmm1, xmmword ptr [rdx + 4*rsi]
        vpmulld xmm1, xmm1, xmmword ptr [rdi + 4*rsi]
        vpaddd  xmm0, xmm1, xmm0
        add     rsi, 4
        cmp     rcx, rsi
        jne     .LBB2_14
        vpshufd xmm1, xmm0, 238
        vpaddd  xmm0, xmm0, xmm1
        vpshufd xmm1, xmm0, 85
        vpaddd  xmm0, xmm0, xmm1
        vmovd   eax, xmm0
        jmp     .LBB2_16
.LBB2_18:
        lea     rcx, [rip + .Lanon.4]
        xor     edi, edi
        mov     rdx, rsi
        mov     rsi, r8
        call    qword ptr [rip + slice_index_fail@GOTPCREL]
.LBB2_19:
        lea     rax, [rip + .Lanon.3]
        xor     edi, edi
        mov     rsi, r8
        mov     rdx, rcx
        mov     rcx, rax
        call    qword ptr [rip + slice_index_fail@GOTPCREL]
.LBB2_6:
        mov     esi, dword ptr [rdx + 4*rcx]
        imul    esi, dword ptr [rdi + 4*rcx]
        inc     rcx
        add     eax, esi
.LBB2_16:
        cmp     r8, rcx
        jne     .LBB2_6
.LBB2_17:
        pop     rcx
        vzeroupper
        ret
.Lanon.3:
        .quad   .Lanon.0
.Lanon.4:
        .quad   .Lanon.0
