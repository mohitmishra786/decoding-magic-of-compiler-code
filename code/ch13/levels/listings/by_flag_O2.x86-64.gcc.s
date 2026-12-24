# GCC 16.2.0, x86-64
# gcc -std=c17 -O2 -S -masm=intel c/levels.c
by_flag:
        mov     r8d, edx
        mov     r9d, ecx
        test    edx, edx
        jle     .L13
        lea     eax, [rdx-1]
        cmp     eax, 2
        jbe     .L21
        mov     eax, ecx
        shr     edx, 2
        pxor    xmm0, xmm0
        neg     eax
        mov     ecx, edx
        sbb     eax, eax
        sal     rcx, 4
        movd    xmm3, eax
        xor     eax, eax
        pshufd  xmm3, xmm3, 0
        pcmpeqd xmm3, xmm0
        pcmpeqd xmm3, xmm0
.L16:
        movdqu  xmm0, XMMWORD PTR [rdi+rax]
        movdqu  xmm1, XMMWORD PTR [rsi+rax]
        movdqa  xmm2, xmm0
        paddd   xmm0, xmm1
        psubd   xmm2, xmm1
        movdqa  xmm1, xmm3
        pandn   xmm1, xmm0
        pand    xmm2, xmm3
        movdqa  xmm0, xmm1
        por     xmm0, xmm2
        movups  XMMWORD PTR [rdi+rax], xmm0
        add     rax, 16
        cmp     rax, rcx
        jne     .L16
        lea     eax, [0+rdx*4]
        cmp     r8d, eax
        je      .L13
.L15:
        mov     ecx, DWORD PTR [rdi+rax*4]
        mov     edx, DWORD PTR [rsi+rax*4]
        test    r9d, r9d
        je      .L24
        sub     ecx, edx
        mov     DWORD PTR [rdi+rax*4], ecx
        add     rax, 1
        cmp     r8d, eax
        jle     .L13
.L20:
        mov     ecx, DWORD PTR [rdi+rax*4]
        mov     edx, DWORD PTR [rsi+rax*4]
        sub     ecx, edx
        mov     DWORD PTR [rdi+rax*4], ecx
        add     rax, 1
        cmp     r8d, eax
        jg      .L20
.L13:
        ret
.L24:
        add     edx, ecx
        mov     DWORD PTR [rdi+rax*4], edx
        add     rax, 1
        cmp     r8d, eax
        jle     .L25
.L19:
        mov     ecx, DWORD PTR [rdi+rax*4]
        mov     edx, DWORD PTR [rsi+rax*4]
        add     edx, ecx
        mov     DWORD PTR [rdi+rax*4], edx
        add     rax, 1
        cmp     r8d, eax
        jg      .L19
.L25:
        ret
.L21:
        xor     eax, eax
        jmp     .L15
