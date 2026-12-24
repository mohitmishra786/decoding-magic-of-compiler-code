# GCC 16.2.0, x86-64
# gcc -std=c17 -O2 -S -masm=intel c/levels.c
add_to:
        mov     r8d, edx
        test    edx, edx
        jle     .L1
        lea     eax, [rdx-1]
        cmp     eax, 2
        jbe     .L6
        shr     edx, 2
        xor     eax, eax
        mov     ecx, edx
        sal     rcx, 4
.L4:
        movdqu  xmm0, XMMWORD PTR [rdi+rax]
        movdqu  xmm1, XMMWORD PTR [rsi+rax]
        paddd   xmm0, xmm1
        movups  XMMWORD PTR [rdi+rax], xmm0
        add     rax, 16
        cmp     rax, rcx
        jne     .L4
        lea     eax, [0+rdx*4]
        cmp     r8d, eax
        je      .L1
.L5:
        mov     edx, DWORD PTR [rsi+rax*4]
        add     DWORD PTR [rdi+rax*4], edx
        add     rax, 1
        cmp     r8d, eax
        jg      .L5
.L1:
        ret
.L6:
        xor     eax, eax
        jmp     .L5
