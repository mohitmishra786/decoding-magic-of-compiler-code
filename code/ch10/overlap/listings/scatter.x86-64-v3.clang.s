# Clang 23.1.8, x86-64-v3
# clang -std=c17 -O3 -march=x86-64-v3 -S -masm=intel c/saxpy.c
scatter:
        test    ecx, ecx
        jle     .LBB3_6
        mov     r8d, ecx
        mov     eax, r8d
        and     eax, 3
        cmp     ecx, 4
        jae     .LBB3_7
        xor     ecx, ecx
        jmp     .LBB3_4
.LBB3_7:
        and     r8d, 2147483644
        xor     ecx, ecx
.LBB3_8:
        vmovss  xmm0, dword ptr [rsi + 4*rcx]
        movsxd  r9, dword ptr [rdx + 4*rcx]
        vaddss  xmm0, xmm0, dword ptr [rdi + 4*r9]
        vmovss  dword ptr [rdi + 4*r9], xmm0
        vmovss  xmm0, dword ptr [rsi + 4*rcx + 4]
        movsxd  r9, dword ptr [rdx + 4*rcx + 4]
        vaddss  xmm0, xmm0, dword ptr [rdi + 4*r9]
        vmovss  dword ptr [rdi + 4*r9], xmm0
        vmovss  xmm0, dword ptr [rsi + 4*rcx + 8]
        movsxd  r9, dword ptr [rdx + 4*rcx + 8]
        vaddss  xmm0, xmm0, dword ptr [rdi + 4*r9]
        vmovss  dword ptr [rdi + 4*r9], xmm0
        vmovss  xmm0, dword ptr [rsi + 4*rcx + 12]
        movsxd  r9, dword ptr [rdx + 4*rcx + 12]
        vaddss  xmm0, xmm0, dword ptr [rdi + 4*r9]
        vmovss  dword ptr [rdi + 4*r9], xmm0
        add     rcx, 4
        cmp     r8, rcx
        jne     .LBB3_8
        test    rax, rax
        je      .LBB3_6
.LBB3_4:
        lea     rdx, [rdx + 4*rcx]
        lea     rcx, [rsi + 4*rcx]
        xor     esi, esi
.LBB3_5:
        vmovss  xmm0, dword ptr [rcx + 4*rsi]
        movsxd  r8, dword ptr [rdx + 4*rsi]
        vaddss  xmm0, xmm0, dword ptr [rdi + 4*r8]
        vmovss  dword ptr [rdi + 4*r8], xmm0
        inc     rsi
        cmp     rax, rsi
        jne     .LBB3_5
.LBB3_6:
        ret
