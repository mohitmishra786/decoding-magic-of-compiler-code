# Clang 23.1.8, x86-64
# clang++ -std=c++20 -O2 -S -masm=intel cpp/work.cc
sum_kept_cpp:
        test    esi, esi
        jle     .LBB0_1
        mov     eax, esi
        cmp     esi, 8
        jae     .LBB0_4
        xor     ecx, ecx
        xor     edx, edx
        jmp     .LBB0_7
.LBB0_1:
        xor     edx, edx
        ret
.LBB0_4:
        mov     ecx, eax
        and     ecx, 2147483640
        mov     edx, eax
        shr     edx, 3
        and     edx, 268435455
        shl     rdx, 5
        pxor    xmm0, xmm0
        xor     esi, esi
        pxor    xmm1, xmm1
.LBB0_5:
        movdqu  xmm2, xmmword ptr [rdi + rsi]
        paddd   xmm1, xmm2
        movdqu  xmm2, xmmword ptr [rdi + rsi + 16]
        paddd   xmm0, xmm2
        add     rsi, 32
        cmp     rdx, rsi
        jne     .LBB0_5
        paddd   xmm0, xmm1
        pshufd  xmm1, xmm0, 238
        paddd   xmm1, xmm0
        pshufd  xmm0, xmm1, 85
        paddd   xmm0, xmm1
        movd    edx, xmm0
        cmp     ecx, eax
        je      .LBB0_8
.LBB0_7:
        add     edx, dword ptr [rdi + 4*rcx]
        inc     rcx
        cmp     rax, rcx
        jne     .LBB0_7
.LBB0_8:
        ret
