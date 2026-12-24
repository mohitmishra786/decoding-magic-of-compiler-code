# GCC 16.2.0, x86-64
# gcc -std=c17 -O3 -S -masm=intel c/index.c
sum_int:
        mov     r8, rdi
        mov     edi, esi
        mov     esi, edx
        test    edx, edx
        jle     .L5
        lea     eax, [rdx-1]
        cmp     eax, 2
        jbe     .L6
        mov     ecx, edx
        movsxd  rax, edi
        pxor    xmm0, xmm0
        shr     ecx, 2
        lea     rax, [r8+rax*4]
        mov     edx, ecx
        sal     rdx, 4
        add     rdx, rax
.L4:
        movdqu  xmm2, XMMWORD PTR [rax]
        add     rax, 16
        paddd   xmm0, xmm2
        cmp     rdx, rax
        jne     .L4
        movdqa  xmm1, xmm0
        lea     edx, [0+rcx*4]
        psrldq  xmm1, 8
        paddd   xmm0, xmm1
        movdqa  xmm1, xmm0
        psrldq  xmm1, 4
        paddd   xmm0, xmm1
        movd    eax, xmm0
        cmp     esi, edx
        je      .L1
.L3:
        lea     ecx, [rdi+rdx]
        movsxd  rcx, ecx
        add     eax, DWORD PTR [r8+rcx*4]
        lea     ecx, [rdx+1]
        cmp     esi, ecx
        jle     .L1
        add     ecx, edi
        add     edx, 2
        movsxd  rcx, ecx
        add     eax, DWORD PTR [r8+rcx*4]
        cmp     esi, edx
        jle     .L1
        add     edi, edx
        movsxd  rdi, edi
        add     eax, DWORD PTR [r8+rdi*4]
        ret
.L5:
        xor     eax, eax
.L1:
        ret
.L6:
        xor     edx, edx
        xor     eax, eax
        jmp     .L3
