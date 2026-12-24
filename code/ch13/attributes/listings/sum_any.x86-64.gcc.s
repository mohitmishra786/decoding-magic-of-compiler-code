# GCC 16.2.0, x86-64
# gcc -std=c17 -O3 -S -masm=intel c/attributes.c
sum_any:
        test    rsi, rsi
        je      .L10
        lea     rax, [rsi-1]
        cmp     rax, 2
        jbe     .L11
        mov     rcx, rsi
        mov     rax, rdi
        pxor    xmm0, xmm0
        shr     rcx, 2
        mov     rdx, rcx
        sal     rdx, 4
        add     rdx, rdi
.L9:
        movdqu  xmm2, XMMWORD PTR [rax]
        add     rax, 16
        paddd   xmm0, xmm2
        cmp     rax, rdx
        jne     .L9
        movdqa  xmm1, xmm0
        lea     rdx, [0+rcx*4]
        psrldq  xmm1, 8
        paddd   xmm0, xmm1
        movdqa  xmm1, xmm0
        psrldq  xmm1, 4
        paddd   xmm0, xmm1
        movd    eax, xmm0
        cmp     rsi, rdx
        je      .L13
.L8:
        lea     rcx, [rdx+1]
        add     eax, DWORD PTR [rdi+rdx*4]
        cmp     rcx, rsi
        jnb     .L6
        lea     rcx, [rdx+2]
        add     eax, DWORD PTR [rdi+4+rdx*4]
        cmp     rcx, rsi
        jnb     .L6
        add     eax, DWORD PTR [rdi+8+rdx*4]
        ret
.L10:
        xor     eax, eax
.L6:
        ret
.L13:
        ret
.L11:
        xor     edx, edx
        xor     eax, eax
        jmp     .L8
