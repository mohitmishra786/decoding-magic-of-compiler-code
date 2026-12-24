# Clang 23.1.8, x86-64
# clang -std=c17 -O2 -S -masm=intel c/swap.c
swap_hidden:
        and     edi, 1
        neg     edi
        test    rcx, rcx
        je      .LBB1_12
        cmp     rcx, 4
        jb      .LBB1_2
        lea     rax, [rsi + 4*rcx]
        lea     r8, [rdx + 4*rcx]
        cmp     rsi, r8
        setb    r8b
        cmp     rdx, rax
        setb    al
        test    r8b, al
        je      .LBB1_5
.LBB1_2:
        xor     eax, eax
.LBB1_8:
        lea     r8, [rax + 1]
        test    cl, 1
        je      .LBB1_10
        mov     r9d, dword ptr [rsi + 4*rax]
        mov     r10d, dword ptr [rdx + 4*rax]
        xor     r10d, r9d
        and     r10d, edi
        xor     r9d, r10d
        mov     dword ptr [rsi + 4*rax], r9d
        xor     dword ptr [rdx + 4*rax], r10d
        mov     rax, r8
.LBB1_10:
        cmp     rcx, r8
        je      .LBB1_12
.LBB1_11:
        mov     r8d, dword ptr [rsi + 4*rax]
        mov     r9d, dword ptr [rdx + 4*rax]
        xor     r9d, r8d
        and     r9d, edi
        xor     r8d, r9d
        mov     dword ptr [rsi + 4*rax], r8d
        xor     dword ptr [rdx + 4*rax], r9d
        mov     r8d, dword ptr [rsi + 4*rax + 4]
        mov     r9d, dword ptr [rdx + 4*rax + 4]
        xor     r9d, r8d
        and     r9d, edi
        xor     r8d, r9d
        mov     dword ptr [rsi + 4*rax + 4], r8d
        xor     dword ptr [rdx + 4*rax + 4], r9d
        add     rax, 2
        cmp     rcx, rax
        jne     .LBB1_11
        jmp     .LBB1_12
.LBB1_5:
        mov     rax, rcx
        and     rax, -4
        movd    xmm0, edi
        pshufd  xmm0, xmm0, 0
        xor     r8d, r8d
.LBB1_6:
        movdqu  xmm1, xmmword ptr [rsi + 4*r8]
        movdqu  xmm2, xmmword ptr [rdx + 4*r8]
        movdqa  xmm3, xmm2
        pxor    xmm3, xmm1
        pand    xmm3, xmm0
        pxor    xmm1, xmm3
        movdqu  xmmword ptr [rsi + 4*r8], xmm1
        pxor    xmm3, xmm2
        movdqu  xmmword ptr [rdx + 4*r8], xmm3
        add     r8, 4
        cmp     rax, r8
        jne     .LBB1_6
        cmp     rcx, rax
        jne     .LBB1_8
.LBB1_12:
        ret
