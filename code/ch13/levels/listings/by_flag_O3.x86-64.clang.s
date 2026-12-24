# Clang 23.1.8, x86-64
# clang -std=c17 -O3 -S -masm=intel c/levels.c
by_flag:
        test    edx, edx
        jle     .LBB2_14
        mov     eax, edx
        test    ecx, ecx
        je      .LBB2_8
        cmp     edx, 8
        jae     .LBB2_4
        xor     ecx, ecx
        jmp     .LBB2_7
.LBB2_8:
        cmp     edx, 8
        jae     .LBB2_10
        xor     ecx, ecx
        jmp     .LBB2_13
.LBB2_4:
        mov     ecx, eax
        and     ecx, 2147483640
        mov     edx, eax
        shr     edx, 3
        and     edx, 268435455
        shl     rdx, 5
        xor     r8d, r8d
.LBB2_5:
        movdqu  xmm0, xmmword ptr [rsi + r8]
        movdqu  xmm1, xmmword ptr [rsi + r8 + 16]
        movdqu  xmm2, xmmword ptr [rdi + r8]
        psubd   xmm2, xmm0
        movdqu  xmm0, xmmword ptr [rdi + r8 + 16]
        psubd   xmm0, xmm1
        movdqu  xmmword ptr [rdi + r8], xmm2
        movdqu  xmmword ptr [rdi + r8 + 16], xmm0
        add     r8, 32
        cmp     rdx, r8
        jne     .LBB2_5
        cmp     ecx, eax
        je      .LBB2_14
.LBB2_7:
        mov     edx, dword ptr [rsi + 4*rcx]
        sub     dword ptr [rdi + 4*rcx], edx
        inc     rcx
        cmp     rax, rcx
        jne     .LBB2_7
        jmp     .LBB2_14
.LBB2_10:
        mov     ecx, eax
        and     ecx, 2147483640
        mov     edx, eax
        shr     edx, 3
        and     edx, 268435455
        shl     rdx, 5
        xor     r8d, r8d
.LBB2_11:
        movdqu  xmm0, xmmword ptr [rsi + r8]
        movdqu  xmm1, xmmword ptr [rsi + r8 + 16]
        movdqu  xmm2, xmmword ptr [rdi + r8]
        paddd   xmm2, xmm0
        movdqu  xmm0, xmmword ptr [rdi + r8 + 16]
        paddd   xmm0, xmm1
        movdqu  xmmword ptr [rdi + r8], xmm2
        movdqu  xmmword ptr [rdi + r8 + 16], xmm0
        add     r8, 32
        cmp     rdx, r8
        jne     .LBB2_11
        cmp     ecx, eax
        je      .LBB2_14
.LBB2_13:
        mov     edx, dword ptr [rsi + 4*rcx]
        add     dword ptr [rdi + 4*rcx], edx
        inc     rcx
        cmp     rax, rcx
        jne     .LBB2_13
.LBB2_14:
        ret
