# Clang 23.1.8, x86-64
# clang -std=c17 -O2 -S -masm=intel c/walk.c
sum_columns:
        add     rdi, 28672
        xor     eax, eax
        xor     ecx, ecx
.LBB1_1:
        movd    xmm1, eax
        pxor    xmm0, xmm0
        xor     eax, eax
.LBB1_2:
        movd    xmm2, dword ptr [rdi + rax - 16384]
        movd    xmm3, dword ptr [rdi + rax - 20480]
        punpckldq xmm3, xmm2
        movd    xmm2, dword ptr [rdi + rax - 24576]
        movd    xmm4, dword ptr [rdi + rax - 28672]
        punpckldq xmm4, xmm2
        punpcklqdq xmm4, xmm3
        paddd   xmm1, xmm4
        movd    xmm2, dword ptr [rdi + rax]
        movd    xmm3, dword ptr [rdi + rax - 4096]
        punpckldq xmm3, xmm2
        movd    xmm2, dword ptr [rdi + rax - 8192]
        movd    xmm4, dword ptr [rdi + rax - 12288]
        punpckldq xmm4, xmm2
        punpcklqdq xmm4, xmm3
        paddd   xmm0, xmm4
        add     rax, 32768
        cmp     rax, 4194304
        jne     .LBB1_2
        paddd   xmm0, xmm1
        pshufd  xmm1, xmm0, 238
        paddd   xmm1, xmm0
        pshufd  xmm0, xmm1, 85
        paddd   xmm0, xmm1
        movd    eax, xmm0
        inc     rcx
        add     rdi, 4
        cmp     rcx, 1024
        jne     .LBB1_1
        ret
