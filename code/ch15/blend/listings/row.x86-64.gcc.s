# GCC 16.2.0, x86-64
# gcc -std=c17 -O2 -S -masm=intel c/blend.c
row:
        mov     r8, rdx
        mov     r9, rcx
        test    rcx, rcx
        je      .L1
        lea     rax, [rcx-1]
        cmp     rax, 2
        jbe     .L6
        mov     rdx, rcx
        mov     r10d, 4
        xor     eax, eax
        shr     rdx, 2
        movd    xmm3, r10d
        mov     rcx, rdx
        pshufd  xmm3, xmm3, 0
        sal     rcx, 4
.L4:
        movdqu  xmm1, XMMWORD PTR [rsi+rax]
        movdqu  xmm2, XMMWORD PTR [r8+rax]
        movdqa  xmm0, xmm1
        pslld   xmm0, 1
        paddd   xmm0, xmm1
        movdqa  xmm1, xmm2
        pslld   xmm1, 2
        paddd   xmm1, xmm2
        paddd   xmm0, xmm1
        paddd   xmm0, xmm3
        psrad   xmm0, 3
        movups  XMMWORD PTR [rdi+rax], xmm0
        add     rax, 16
        cmp     rax, rcx
        jne     .L4
        lea     rax, [0+rdx*4]
        cmp     r9, rax
        je      .L13
.L5:
        mov     edx, DWORD PTR [r8+rax*4]
        lea     ecx, [rdx+rdx*4]
        mov     edx, DWORD PTR [rsi+rax*4]
        lea     edx, [rdx+rdx*2]
        lea     edx, [rcx+4+rdx]
        sar     edx, 3
        mov     DWORD PTR [rdi+rax*4], edx
        add     rax, 1
        cmp     rax, r9
        jb      .L5
.L1:
        ret
.L13:
        ret
.L6:
        xor     eax, eax
        jmp     .L5
