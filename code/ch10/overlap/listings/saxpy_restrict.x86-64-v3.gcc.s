# GCC 16.2.0, x86-64-v3
# gcc -std=c17 -O3 -march=x86-64-v3 -S -masm=intel c/saxpy.c
saxpy_restrict:
        vmovaps xmm3, xmm0
        vbroadcastss ymm2, xmm0
        mov     r8d, edx
        test    edx, edx
        jle     .L20
        lea     eax, [rdx-1]
        cmp     eax, 6
        jbe     .L18
        mov     ecx, edx
        vmovaps ymm1, ymm2
        xor     eax, eax
        shr     ecx, 3
        mov     edx, ecx
        sal     rdx, 5
.L16:
        vmulps  ymm0, ymm1, YMMWORD PTR [rsi+rax]
        vaddps  ymm0, ymm0, YMMWORD PTR [rdi+rax]
        vmovups YMMWORD PTR [rdi+rax], ymm0
        add     rax, 32
        cmp     rdx, rax
        jne     .L16
        lea     eax, [0+rcx*8]
        cmp     r8d, eax
        je      .L20
        mov     edx, eax
.L15:
        mov     ecx, r8d
        sub     ecx, eax
        lea     r9d, [rcx-1]
        cmp     r9d, 2
        jbe     .L17
        vmulps  xmm2, xmm2, XMMWORD PTR [rsi+rax*4]
        vaddps  xmm2, xmm2, XMMWORD PTR [rdi+rax*4]
        vmovups XMMWORD PTR [rdi+rax*4], xmm2
        mov     eax, ecx
        and     eax, -4
        and     ecx, 3
        je      .L20
        add     edx, eax
.L17:
        mov     r9d, edx
        lea     ecx, [rdx+1]
        lea     rax, [0+r9*4]
        vmulss  xmm0, xmm3, DWORD PTR [rsi+r9*4]
        vaddss  xmm0, xmm0, DWORD PTR [rdi+rax]
        vmovss  DWORD PTR [rdi+rax], xmm0
        cmp     r8d, ecx
        jle     .L20
        vmulss  xmm0, xmm3, DWORD PTR [rsi+4+rax]
        add     edx, 2
        vaddss  xmm0, xmm0, DWORD PTR [rdi+4+rax]
        vmovss  DWORD PTR [rdi+4+rax], xmm0
        cmp     r8d, edx
        jle     .L20
        vmulss  xmm3, xmm3, DWORD PTR [rsi+8+rax]
        vaddss  xmm3, xmm3, DWORD PTR [rdi+8+rax]
        vmovss  DWORD PTR [rdi+8+rax], xmm3
.L20:
        vzeroupper
        ret
.L18:
        xor     eax, eax
        xor     edx, edx
        jmp     .L15
