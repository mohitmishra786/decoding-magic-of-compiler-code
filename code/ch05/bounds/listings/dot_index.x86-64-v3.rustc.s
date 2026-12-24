# rustc 1.100.1, x86-64-v3
# rustc --crate-type=lib --emit=asm -O -C target-cpu=x86-64-v3 \
#   -C llvm-args=-x86-asm-syntax=intel rust/dot.rs
dot_index:
        push    rax
        test    r8, r8
        je      .LBB0_1
        lea     rax, [r8 - 1]
        cmp     rcx, rsi
        mov     r9, rsi
        cmovb   r9, rcx
        cmp     r9, rax
        cmovae  r9, rax
        cmp     r9, 32
        jae     .LBB0_4
        xor     eax, eax
        xor     r9d, r9d
        jmp     .LBB0_7
.LBB0_1:
        xor     eax, eax
        pop     rcx
        ret
.LBB0_4:
        inc     r9
        mov     eax, r9d
        and     eax, 31
        mov     r10d, 32
        cmovne  r10, rax
        sub     r9, r10
        vpxor   xmm0, xmm0, xmm0
        xor     eax, eax
        vpxor   xmm1, xmm1, xmm1
        vpxor   xmm2, xmm2, xmm2
        vpxor   xmm3, xmm3, xmm3
.LBB0_5:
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
        cmp     r9, rax
        jne     .LBB0_5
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
.LBB0_7:
        cmp     rsi, r9
        je      .LBB0_12
        cmp     rcx, r9
        je      .LBB0_11
        mov     r10d, dword ptr [rdx + 4*r9]
        imul    r10d, dword ptr [rdi + 4*r9]
        inc     r9
        add     eax, r10d
        cmp     r8, r9
        jne     .LBB0_7
        pop     rcx
        vzeroupper
        ret
.LBB0_12:
        lea     rdx, [rip + .Lanon.1]
        mov     rdi, rsi
        vzeroupper
        call    qword ptr [rip + panic_bounds_check@GOTPCREL]
.LBB0_11:
        lea     rdx, [rip + .Lanon.2]
        mov     rdi, rcx
        mov     rsi, rcx
        vzeroupper
        call    qword ptr [rip + panic_bounds_check@GOTPCREL]
.Lanon.1:
        .quad   .Lanon.0
.Lanon.2:
        .quad   .Lanon.0
