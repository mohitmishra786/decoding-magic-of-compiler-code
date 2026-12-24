# Clang 23.1.8, x86-64
# clang -std=c17 -O3 -S -masm=intel c/index.c
sum_int:
        test    edx, edx
        jle     .LBB0_1
        movsxd  rsi, esi
        mov     ecx, edx
        cmp     edx, 8
        jae     .LBB0_4
        xor     edx, edx
        xor     eax, eax
        jmp     .LBB0_7
.LBB0_1:
        xor     eax, eax
        ret
.LBB0_4:
        mov     edx, ecx
        and     edx, 2147483640
        mov     eax, ecx
        shr     eax, 3
        and     eax, 268435455
        shl     rax, 5
        lea     r8, [rdi + 4*rsi]
        add     r8, 16
        pxor    xmm0, xmm0
        xor     r9d, r9d
        pxor    xmm1, xmm1
.LBB0_5:
        movdqu  xmm2, xmmword ptr [r8 + r9 - 16]
        paddd   xmm1, xmm2
        movdqu  xmm2, xmmword ptr [r8 + r9]
        paddd   xmm0, xmm2
        add     r9, 32
        cmp     rax, r9
        jne     .LBB0_5
        paddd   xmm0, xmm1
        pshufd  xmm1, xmm0, 238
        paddd   xmm1, xmm0
        pshufd  xmm0, xmm1, 85
        paddd   xmm0, xmm1
        movd    eax, xmm0
        cmp     edx, ecx
        je      .LBB0_9
.LBB0_7:
        lea     rsi, [rdi + 4*rsi]
.LBB0_8:
        add     eax, dword ptr [rsi + 4*rdx]
        inc     rdx
        cmp     rcx, rdx
        jne     .LBB0_8
.LBB0_9:
        ret
