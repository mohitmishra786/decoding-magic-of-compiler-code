# Clang 23.1.8, x86-64
# clang -std=c17 -O3 -S -masm=intel c/levels.c
add_to:
        test    edx, edx
        jle     .LBB0_7
        mov     eax, edx
        cmp     edx, 8
        jae     .LBB0_3
        xor     ecx, ecx
        jmp     .LBB0_6
.LBB0_3:
        mov     ecx, eax
        and     ecx, 2147483640
        mov     edx, eax
        shr     edx, 3
        and     edx, 268435455
        shl     rdx, 5
        xor     r8d, r8d
.LBB0_4:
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
        jne     .LBB0_4
        cmp     ecx, eax
        je      .LBB0_7
.LBB0_6:
        mov     edx, dword ptr [rsi + 4*rcx]
        add     dword ptr [rdi + 4*rcx], edx
        inc     rcx
        cmp     rax, rcx
        jne     .LBB0_6
.LBB0_7:
        ret
