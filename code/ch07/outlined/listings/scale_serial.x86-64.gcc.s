# GCC 16.2.0, x86-64
# gcc -std=c17 -O2 -fopenmp -S -masm=intel c/scale.c
scale_serial:
        movaps  xmm2, xmm0
        test    esi, esi
        jle     .L12
        lea     eax, [rsi-1]
        cmp     eax, 2
        jbe     .L17
        mov     edx, esi
        movaps  xmm1, xmm0
        mov     rax, rdi
        shr     edx, 2
        shufps  xmm1, xmm1, 0
        mov     ecx, edx
        sal     rcx, 4
        add     rcx, rdi
.L15:
        movups  xmm0, XMMWORD PTR [rax]
        add     rax, 16
        mulps   xmm0, xmm1
        movups  XMMWORD PTR [rax-16], xmm0
        cmp     rax, rcx
        jne     .L15
        lea     eax, [0+rdx*4]
        cmp     esi, eax
        je      .L12
.L16:
        movss   xmm0, DWORD PTR [rdi+rax*4]
        mulss   xmm0, xmm2
        movss   DWORD PTR [rdi+rax*4], xmm0
        add     rax, 1
        cmp     esi, eax
        jg      .L16
.L12:
        ret
.L17:
        xor     eax, eax
        jmp     .L16
