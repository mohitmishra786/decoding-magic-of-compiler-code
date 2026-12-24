# rustc 1.100.1, x86-64
# rustc --crate-type=lib --emit=asm -O \
#   -C llvm-args=-x86-asm-syntax=intel rust/work.rs
sum_kept_rs:
        test    rsi, rsi
        je      .LBB0_1
        cmp     rsi, 8
        jae     .LBB0_5
        xor     eax, eax
        xor     ecx, ecx
        jmp     .LBB0_4
.LBB0_1:
        xor     ecx, ecx
        mov     dword ptr [rsp - 4], ecx
        lea     rax, [rsp - 4]
        ret
.LBB0_5:
        mov     rax, rsi
        and     rax, -8
        pxor    xmm0, xmm0
        xor     ecx, ecx
        pxor    xmm1, xmm1
.LBB0_6:
        movdqu  xmm2, xmmword ptr [rdi + 4*rcx]
        paddd   xmm1, xmm2
        movdqu  xmm2, xmmword ptr [rdi + 4*rcx + 16]
        paddd   xmm0, xmm2
        add     rcx, 8
        cmp     rax, rcx
        jne     .LBB0_6
        paddd   xmm0, xmm1
        pshufd  xmm1, xmm0, 238
        paddd   xmm1, xmm0
        pshufd  xmm0, xmm1, 85
        paddd   xmm0, xmm1
        movd    ecx, xmm0
        jmp     .LBB0_8
.LBB0_4:
        add     ecx, dword ptr [rdi + 4*rax]
        inc     rax
.LBB0_8:
        cmp     rsi, rax
        jne     .LBB0_4
        mov     dword ptr [rsp - 4], ecx
        lea     rax, [rsp - 4]
        ret
