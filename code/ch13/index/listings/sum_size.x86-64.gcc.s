# GCC 16.2.0, x86-64
# gcc -std=c17 -O3 -S -masm=intel c/index.c
sum_size:
        mov     r8, rdi
        mov     rdi, rsi
        mov     rsi, rdx
        test    rdx, rdx
        je      .L18
        lea     rax, [rdx-1]
        cmp     rax, 2
        jbe     .L19
        mov     rcx, rdx
        lea     rax, [r8+rdi*4]
        pxor    xmm0, xmm0
        shr     rcx, 2
        mov     rdx, rcx
        sal     rdx, 4
        add     rdx, rax
.L17:
        movdqu  xmm2, XMMWORD PTR [rax]
        add     rax, 16
        paddd   xmm0, xmm2
        cmp     rdx, rax
        jne     .L17
        movdqa  xmm1, xmm0
        lea     rdx, [0+rcx*4]
        psrldq  xmm1, 8
        paddd   xmm0, xmm1
        movdqa  xmm1, xmm0
        psrldq  xmm1, 4
        paddd   xmm0, xmm1
        movd    eax, xmm0
        cmp     rsi, rdx
        je      .L21
.L16:
        lea     rcx, [rdi+rdx]
        add     eax, DWORD PTR [r8+rcx*4]
        lea     rcx, [rdx+1]
        cmp     rcx, rsi
        jnb     .L14
        add     rcx, rdi
        add     rdx, 2
        add     eax, DWORD PTR [r8+rcx*4]
        cmp     rdx, rsi
        jnb     .L14
        add     rdi, rdx
        add     eax, DWORD PTR [r8+rdi*4]
        ret
.L18:
        xor     eax, eax
.L14:
        ret
.L21:
        ret
.L19:
        xor     edx, edx
        xor     eax, eax
        jmp     .L16
