# Clang 23.1.8, x86-64
# clang -std=c17 -O2 -S -masm=intel c/work.c
sum_returned:
        test    esi, esi
        jle     .LBB1_1
        mov     ecx, esi
        cmp     esi, 8
        jae     .LBB1_4
        xor     edx, edx
        xor     eax, eax
        jmp     .LBB1_7
.LBB1_1:
        xor     eax, eax
        ret
.LBB1_4:
        mov     edx, ecx
        and     edx, 2147483640
        mov     eax, ecx
        shr     eax, 3
        and     eax, 268435455
        shl     rax, 5
        pxor    xmm0, xmm0
        xor     esi, esi
        pxor    xmm1, xmm1
.LBB1_5:
        movdqu  xmm2, xmmword ptr [rdi + rsi]
        paddd   xmm1, xmm2
        movdqu  xmm2, xmmword ptr [rdi + rsi + 16]
        paddd   xmm0, xmm2
        add     rsi, 32
        cmp     rax, rsi
        jne     .LBB1_5
        paddd   xmm0, xmm1
        pshufd  xmm1, xmm0, 238
        paddd   xmm1, xmm0
        pshufd  xmm0, xmm1, 85
        paddd   xmm0, xmm1
        movd    eax, xmm0
        cmp     edx, ecx
        je      .LBB1_8
.LBB1_7:
        add     eax, dword ptr [rdi + 4*rdx]
        inc     rdx
        cmp     rcx, rdx
        jne     .LBB1_7
.LBB1_8:
        ret
