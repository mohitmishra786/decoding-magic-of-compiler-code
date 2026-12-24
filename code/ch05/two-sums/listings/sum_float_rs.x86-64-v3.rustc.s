# rustc 1.100.1, x86-64-v3
# rustc --crate-type=lib --emit=asm -O -C target-cpu=x86-64-v3 \
#   -C llvm-args=-x86-asm-syntax=intel rust/sum.rs
sum_float_rs:
        test    rsi, rsi
        je      .LBB0_1
        mov     eax, esi
        and     eax, 7
        cmp     rsi, 8
        jae     .LBB0_4
        vxorps  xmm0, xmm0, xmm0
        xor     ecx, ecx
        jmp     .LBB0_7
.LBB0_1:
        vxorps  xmm0, xmm0, xmm0
        ret
.LBB0_4:
        and     rsi, -8
        vxorps  xmm0, xmm0, xmm0
        xor     ecx, ecx
.LBB0_5:
        vaddss  xmm0, xmm0, dword ptr [rdi + 4*rcx]
        vaddss  xmm0, xmm0, dword ptr [rdi + 4*rcx + 4]
        vaddss  xmm0, xmm0, dword ptr [rdi + 4*rcx + 8]
        vaddss  xmm0, xmm0, dword ptr [rdi + 4*rcx + 12]
        vaddss  xmm0, xmm0, dword ptr [rdi + 4*rcx + 16]
        vaddss  xmm0, xmm0, dword ptr [rdi + 4*rcx + 20]
        vaddss  xmm0, xmm0, dword ptr [rdi + 4*rcx + 24]
        vaddss  xmm0, xmm0, dword ptr [rdi + 4*rcx + 28]
        add     rcx, 8
        cmp     rsi, rcx
        jne     .LBB0_5
        test    rax, rax
        je      .LBB0_9
.LBB0_7:
        lea     rcx, [rdi + 4*rcx]
        xor     edx, edx
.LBB0_8:
        vaddss  xmm0, xmm0, dword ptr [rcx + 4*rdx]
        inc     rdx
        cmp     rax, rdx
        jne     .LBB0_8
.LBB0_9:
        ret
