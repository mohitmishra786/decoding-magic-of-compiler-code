# Clang 23.1.8, x86-64
# clang -std=c17 -O3 -S -masm=intel c/index.c
sum_unsigned:
        test    edx, edx
        je      .LBB1_1
        mov     ecx, edx
        cmp     edx, 12
        jb      .LBB1_3
        lea     rax, [rcx - 1]
        mov     edx, esi
        add     edx, eax
        setb    dl
        shr     rax, 32
        setne   al
        or      al, dl
        je      .LBB1_5
.LBB1_3:
        xor     edx, edx
        xor     eax, eax
.LBB1_8:
        mov     r9, rcx
        mov     esi, esi
        mov     r8, rdx
        and     r9, 3
        je      .LBB1_10
.LBB1_9:
        lea     r10d, [rsi + r8]
        add     eax, dword ptr [rdi + 4*r10]
        inc     r8
        dec     r9
        jne     .LBB1_9
.LBB1_10:
        sub     rdx, rcx
        cmp     rdx, -4
        ja      .LBB1_12
.LBB1_11:
        lea     edx, [rsi + r8]
        add     eax, dword ptr [rdi + 4*rdx]
        lea     edx, [rsi + r8]
        inc     edx
        add     eax, dword ptr [rdi + 4*rdx]
        lea     edx, [rsi + r8]
        add     edx, 2
        add     eax, dword ptr [rdi + 4*rdx]
        lea     edx, [rsi + r8]
        add     edx, 3
        add     eax, dword ptr [rdi + 4*rdx]
        add     r8, 4
        cmp     rcx, r8
        jne     .LBB1_11
        jmp     .LBB1_12
.LBB1_1:
        xor     eax, eax
        ret
.LBB1_5:
        mov     edx, ecx
        and     edx, -8
        pxor    xmm0, xmm0
        mov     eax, esi
        mov     r8, rdx
        pxor    xmm1, xmm1
.LBB1_6:
        mov     r9d, eax
        movdqu  xmm2, xmmword ptr [rdi + 4*r9]
        paddd   xmm1, xmm2
        movdqu  xmm2, xmmword ptr [rdi + 4*r9 + 16]
        paddd   xmm0, xmm2
        add     eax, 8
        add     r8, -8
        jne     .LBB1_6
        paddd   xmm0, xmm1
        pshufd  xmm1, xmm0, 238
        paddd   xmm1, xmm0
        pshufd  xmm0, xmm1, 85
        paddd   xmm0, xmm1
        movd    eax, xmm0
        cmp     edx, ecx
        jne     .LBB1_8
.LBB1_12:
        ret
