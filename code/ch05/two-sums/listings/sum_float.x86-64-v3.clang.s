# Clang 23.1.8, x86-64-v3
# clang -std=c17 -O3 -march=x86-64-v3 -S -masm=intel c/sum.c
sum_float:
        test    esi, esi
        jle     .LBB1_1
        mov     edx, esi
        mov     eax, edx
        and     eax, 7
        cmp     esi, 8
        jae     .LBB1_8
        vxorps  xmm0, xmm0, xmm0
        xor     ecx, ecx
        jmp     .LBB1_5
.LBB1_1:
        vxorps  xmm0, xmm0, xmm0
        ret
.LBB1_8:
        and     edx, 2147483640
        vxorps  xmm0, xmm0, xmm0
        xor     ecx, ecx
.LBB1_9:
        vaddss  xmm0, xmm0, dword ptr [rdi + 4*rcx]
        vaddss  xmm0, xmm0, dword ptr [rdi + 4*rcx + 4]
        vaddss  xmm0, xmm0, dword ptr [rdi + 4*rcx + 8]
        vaddss  xmm0, xmm0, dword ptr [rdi + 4*rcx + 12]
        vaddss  xmm0, xmm0, dword ptr [rdi + 4*rcx + 16]
        vaddss  xmm0, xmm0, dword ptr [rdi + 4*rcx + 20]
        vaddss  xmm0, xmm0, dword ptr [rdi + 4*rcx + 24]
        vaddss  xmm0, xmm0, dword ptr [rdi + 4*rcx + 28]
        add     rcx, 8
        cmp     rdx, rcx
        jne     .LBB1_9
        test    rax, rax
        je      .LBB1_7
.LBB1_5:
        lea     rcx, [rdi + 4*rcx]
        xor     edx, edx
.LBB1_6:
        vaddss  xmm0, xmm0, dword ptr [rcx + 4*rdx]
        inc     rdx
        cmp     rax, rdx
        jne     .LBB1_6
.LBB1_7:
        ret
