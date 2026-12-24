# Clang 23.1.8, x86-64
# clang -std=c17 -O2 -S -masm=intel c/levels.c
by_flag:
        test    edx, edx
        jle     .LBB2_9
        mov     eax, edx
        cmp     edx, 8
        jae     .LBB2_3
        xor     edx, edx
        jmp     .LBB2_8
.LBB2_3:
        mov     edx, eax
        and     edx, 2147483640
        mov     r8d, eax
        shr     r8d, 3
        and     r8d, 268435455
        shl     r8, 5
        xor     r9d, r9d
        jmp     .LBB2_4
.LBB2_6:
        movdqu  xmm2, xmmword ptr [rdi + r9]
        paddd   xmm2, xmm1
        movdqu  xmm1, xmmword ptr [rdi + r9 + 16]
        paddd   xmm1, xmm0
        movdqu  xmmword ptr [rdi + r9], xmm2
        movdqu  xmmword ptr [rdi + r9 + 16], xmm1
        add     r9, 32
        cmp     r8, r9
        je      .LBB2_7
.LBB2_4:
        movdqu  xmm1, xmmword ptr [rsi + r9]
        movdqu  xmm0, xmmword ptr [rsi + r9 + 16]
        test    ecx, ecx
        je      .LBB2_6
        pxor    xmm2, xmm2
        psubd   xmm2, xmm1
        pxor    xmm3, xmm3
        psubd   xmm3, xmm0
        movdqa  xmm1, xmm2
        movdqa  xmm0, xmm3
        jmp     .LBB2_6
.LBB2_7:
        cmp     edx, eax
        je      .LBB2_9
.LBB2_8:
        mov     r8d, dword ptr [rsi + 4*rdx]
        mov     r9d, r8d
        neg     r9d
        test    ecx, ecx
        cmove   r9d, r8d
        add     dword ptr [rdi + 4*rdx], r9d
        inc     rdx
        cmp     rax, rdx
        jne     .LBB2_8
.LBB2_9:
        ret
