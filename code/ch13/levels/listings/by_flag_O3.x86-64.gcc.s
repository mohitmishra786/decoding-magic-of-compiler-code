# GCC 16.2.0, x86-64
# gcc -std=c17 -O3 -S -masm=intel c/levels.c
by_flag:
        test    edx, edx
        jle     .L15
        lea     eax, [rdx-1]
        test    ecx, ecx
        jne     .L17
        cmp     eax, 2
        jbe     .L24
        mov     r8d, edx
        xor     eax, eax
        shr     r8d, 2
        mov     ecx, r8d
        sal     rcx, 4
.L19:
        movdqu  xmm0, XMMWORD PTR [rdi+rax]
        movdqu  xmm2, XMMWORD PTR [rsi+rax]
        paddd   xmm0, xmm2
        movups  XMMWORD PTR [rdi+rax], xmm0
        add     rax, 16
        cmp     rcx, rax
        jne     .L19
        lea     eax, [0+r8*4]
        mov     ecx, eax
        cmp     edx, eax
        je      .L15
.L18:
        sub     edx, eax
        cmp     edx, 1
        je      .L20
        movq    xmm1, QWORD PTR [rdi+rax*4]
        movq    xmm0, QWORD PTR [rsi+rax*4]
        paddd   xmm0, xmm1
        movq    QWORD PTR [rdi+rax*4], xmm0
        mov     eax, edx
        and     eax, -2
        and     edx, 1
        je      .L15
        add     ecx, eax
.L20:
        mov     ecx, ecx
        mov     eax, DWORD PTR [rsi+rcx*4]
        add     DWORD PTR [rdi+rcx*4], eax
        ret
.L17:
        cmp     eax, 2
        jbe     .L25
        mov     r8d, edx
        xor     eax, eax
        shr     r8d, 2
        mov     ecx, r8d
        sal     rcx, 4
.L22:
        movdqu  xmm0, XMMWORD PTR [rdi+rax]
        movdqu  xmm3, XMMWORD PTR [rsi+rax]
        psubd   xmm0, xmm3
        movups  XMMWORD PTR [rdi+rax], xmm0
        add     rax, 16
        cmp     rax, rcx
        jne     .L22
        lea     eax, [0+r8*4]
        mov     ecx, eax
        cmp     edx, eax
        je      .L15
.L21:
        sub     edx, eax
        cmp     edx, 1
        je      .L23
        movq    xmm0, QWORD PTR [rdi+rax*4]
        movq    xmm1, QWORD PTR [rsi+rax*4]
        psubd   xmm0, xmm1
        movq    QWORD PTR [rdi+rax*4], xmm0
        mov     eax, edx
        and     eax, -2
        and     edx, 1
        je      .L15
        add     ecx, eax
.L23:
        mov     eax, DWORD PTR [rsi+rcx*4]
        sub     DWORD PTR [rdi+rcx*4], eax
.L15:
        ret
.L25:
        xor     eax, eax
        xor     ecx, ecx
        jmp     .L21
.L24:
        xor     eax, eax
        jmp     .L18
