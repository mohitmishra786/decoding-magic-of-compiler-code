# GCC 16.2.0, x86-64
# gcc -std=c17 -O3 -S -masm=intel c/levels.c
add_to:
        test    edx, edx
        jle     .L1
        lea     eax, [rdx-1]
        cmp     eax, 2
        jbe     .L6
        mov     r8d, edx
        xor     eax, eax
        shr     r8d, 2
        mov     ecx, r8d
        sal     rcx, 4
.L4:
        movdqu  xmm0, XMMWORD PTR [rdi+rax]
        movdqu  xmm2, XMMWORD PTR [rsi+rax]
        paddd   xmm0, xmm2
        movups  XMMWORD PTR [rdi+rax], xmm0
        add     rax, 16
        cmp     rax, rcx
        jne     .L4
        lea     eax, [0+r8*4]
        mov     ecx, eax
        cmp     edx, eax
        je      .L1
.L3:
        sub     edx, eax
        cmp     edx, 1
        je      .L5
        movq    xmm1, QWORD PTR [rdi+rax*4]
        movq    xmm0, QWORD PTR [rsi+rax*4]
        paddd   xmm0, xmm1
        movq    QWORD PTR [rdi+rax*4], xmm0
        mov     eax, edx
        and     eax, -2
        and     edx, 1
        je      .L1
        add     ecx, eax
.L5:
        mov     eax, DWORD PTR [rsi+rcx*4]
        add     DWORD PTR [rdi+rcx*4], eax
.L1:
        ret
.L6:
        xor     eax, eax
        xor     ecx, ecx
        jmp     .L3
