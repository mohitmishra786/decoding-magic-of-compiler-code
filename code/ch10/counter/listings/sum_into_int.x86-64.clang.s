# Clang 23.1.8, x86-64
# clang -std=c17 -O2 -S -masm=intel c/counter.c
sum_into_int:
        test    edx, edx
        jle     .LBB0_13
        mov     ecx, dword ptr [rdi]
        mov     eax, edx
        cmp     edx, 8
        jb      .LBB0_2
        lea     rdx, [rdi + 4]
        lea     r8, [rsi + 4*rax]
        cmp     rdi, r8
        setb    r8b
        cmp     rsi, rdx
        setb    dl
        test    r8b, dl
        je      .LBB0_5
.LBB0_2:
        xor     edx, edx
.LBB0_9:
        mov     r9, rax
        mov     r8, rdx
        and     r9, 3
        je      .LBB0_11
.LBB0_10:
        xor     r10d, r10d
        cmp     dword ptr [rsi + 4*r8], 0
        setg    r10b
        add     ecx, r10d
        mov     dword ptr [rdi], ecx
        inc     r8
        dec     r9
        jne     .LBB0_10
.LBB0_11:
        sub     rdx, rax
        cmp     rdx, -4
        ja      .LBB0_13
.LBB0_12:
        xor     edx, edx
        cmp     dword ptr [rsi + 4*r8], 0
        setg    dl
        add     ecx, edx
        mov     dword ptr [rdi], ecx
        xor     edx, edx
        cmp     dword ptr [rsi + 4*r8 + 4], 0
        setg    dl
        add     edx, ecx
        mov     dword ptr [rdi], edx
        xor     r9d, r9d
        cmp     dword ptr [rsi + 4*r8 + 8], 0
        setg    r9b
        add     r9d, edx
        mov     dword ptr [rdi], r9d
        xor     ecx, ecx
        cmp     dword ptr [rsi + 4*r8 + 12], 0
        setg    cl
        add     ecx, r9d
        mov     dword ptr [rdi], ecx
        add     r8, 4
        cmp     rax, r8
        jne     .LBB0_12
        jmp     .LBB0_13
.LBB0_5:
        mov     edx, eax
        and     edx, 2147483640
        movd    xmm0, ecx
        mov     ecx, eax
        shr     ecx, 3
        and     ecx, 268435455
        shl     rcx, 5
        pxor    xmm2, xmm2
        xor     r8d, r8d
        pxor    xmm1, xmm1
.LBB0_6:
        movdqu  xmm3, xmmword ptr [rsi + r8]
        movdqu  xmm4, xmmword ptr [rsi + r8 + 16]
        pcmpgtd xmm3, xmm2
        psubd   xmm0, xmm3
        pcmpgtd xmm4, xmm2
        psubd   xmm1, xmm4
        add     r8, 32
        cmp     rcx, r8
        jne     .LBB0_6
        paddd   xmm1, xmm0
        pshufd  xmm2, xmm1, 238
        paddd   xmm2, xmm1
        pshufd  xmm0, xmm2, 85
        paddd   xmm0, xmm2
        movd    dword ptr [rdi], xmm0
        cmp     edx, eax
        jne     .LBB0_8
.LBB0_13:
        ret
.LBB0_8:
        movd    ecx, xmm0
        jmp     .LBB0_9
