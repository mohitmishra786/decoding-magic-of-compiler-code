# GCC 16.2.0, x86-64-v3
# gcc -std=c17 -O3 -march=x86-64-v3 -S -masm=intel c/saxpy.c
saxpy:
        vmovaps xmm3, xmm0
        vbroadcastss ymm2, xmm0
        test    edx, edx
        jle     .L11
        lea     ecx, [rdx-1]
        mov     r8d, edx
        cmp     ecx, 2
        jbe     .L3
        mov     rax, rdi
        sub     rax, rsi
        sub     rax, 4
        cmp     rax, 24
        jbe     .L3
        cmp     ecx, 6
        jbe     .L8
        shr     r8d, 3
        vmovaps ymm1, ymm2
        xor     eax, eax
        mov     ecx, r8d
        sal     rcx, 5
.L5:
        vmulps  ymm0, ymm1, YMMWORD PTR [rsi+rax]
        vaddps  ymm0, ymm0, YMMWORD PTR [rdi+rax]
        vmovups YMMWORD PTR [rdi+rax], ymm0
        add     rax, 32
        cmp     rcx, rax
        jne     .L5
        lea     eax, [0+r8*8]
        cmp     edx, eax
        je      .L11
        mov     r8d, edx
        mov     ecx, eax
        sub     r8d, eax
        lea     r9d, [r8-1]
        cmp     r9d, 2
        jbe     .L6
.L4:
        vmulps  xmm0, xmm2, XMMWORD PTR [rsi+rax*4]
        vaddps  xmm0, xmm0, XMMWORD PTR [rdi+rax*4]
        vmovups XMMWORD PTR [rdi+rax*4], xmm0
        mov     eax, r8d
        and     eax, -4
        and     r8d, 3
        je      .L11
        add     ecx, eax
.L6:
        mov     r9d, ecx
        lea     r8d, [rcx+1]
        vmulss  xmm0, xmm3, DWORD PTR [rsi+r9*4]
        lea     rax, [0+r9*4]
        vaddss  xmm0, xmm0, DWORD PTR [rdi+rax]
        vmovss  DWORD PTR [rdi+rax], xmm0
        cmp     edx, r8d
        jle     .L11
        vmulss  xmm0, xmm3, DWORD PTR [rsi+4+rax]
        add     ecx, 2
        vaddss  xmm0, xmm0, DWORD PTR [rdi+4+rax]
        vmovss  DWORD PTR [rdi+4+rax], xmm0
        cmp     edx, ecx
        jle     .L11
        vmulss  xmm3, xmm3, DWORD PTR [rsi+8+rax]
        vaddss  xmm3, xmm3, DWORD PTR [rdi+8+rax]
        vmovss  DWORD PTR [rdi+8+rax], xmm3
.L11:
        vzeroupper
        ret
.L3:
        mov     edx, edx
        xor     eax, eax
        sal     rdx, 2
.L7:
        vmulss  xmm0, xmm3, DWORD PTR [rsi+rax]
        vaddss  xmm0, xmm0, DWORD PTR [rdi+rax]
        vmovss  DWORD PTR [rdi+rax], xmm0
        add     rax, 4
        cmp     rdx, rax
        jne     .L7
        vzeroupper
        ret
.L8:
        xor     eax, eax
        xor     ecx, ecx
        jmp     .L4
