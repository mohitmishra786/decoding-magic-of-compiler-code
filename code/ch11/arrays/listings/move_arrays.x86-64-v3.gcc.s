# GCC 16.2.0, x86-64-v3
# gcc -std=c17 -O3 -march=x86-64-v3 -S -masm=intel c/particles.c
move_arrays:
        vmovaps xmm3, xmm0
        vbroadcastss ymm2, xmm0
        test    esi, esi
        jle     .L24
        mov     rdx, QWORD PTR [rdi]
        mov     rcx, QWORD PTR [rdi+24]
        lea     edi, [rsi-1]
        mov     r8d, esi
        cmp     edi, 2
        jbe     .L16
        lea     rax, [rdx-4]
        sub     rax, rcx
        cmp     rax, 24
        jbe     .L16
        cmp     edi, 6
        jbe     .L21
        shr     r8d, 3
        vmovaps ymm1, ymm2
        xor     eax, eax
        mov     edi, r8d
        sal     rdi, 5
.L18:
        vmulps  ymm0, ymm1, YMMWORD PTR [rcx+rax]
        vaddps  ymm0, ymm0, YMMWORD PTR [rdx+rax]
        vmovups YMMWORD PTR [rdx+rax], ymm0
        add     rax, 32
        cmp     rdi, rax
        jne     .L18
        lea     eax, [0+r8*8]
        cmp     esi, eax
        je      .L24
        mov     r8d, esi
        mov     edi, eax
        sub     r8d, eax
        lea     r9d, [r8-1]
        cmp     r9d, 2
        jbe     .L19
.L17:
        vmulps  xmm0, xmm2, XMMWORD PTR [rcx+rax*4]
        vaddps  xmm0, xmm0, XMMWORD PTR [rdx+rax*4]
        vmovups XMMWORD PTR [rdx+rax*4], xmm0
        mov     eax, r8d
        and     eax, -4
        and     r8d, 3
        je      .L24
        add     edi, eax
.L19:
        mov     r9d, edi
        lea     r8d, [rdi+1]
        vmulss  xmm0, xmm3, DWORD PTR [rcx+r9*4]
        lea     rax, [0+r9*4]
        vaddss  xmm0, xmm0, DWORD PTR [rdx+rax]
        vmovss  DWORD PTR [rdx+rax], xmm0
        cmp     esi, r8d
        jle     .L24
        vmulss  xmm0, xmm3, DWORD PTR [rcx+4+rax]
        add     edi, 2
        vaddss  xmm0, xmm0, DWORD PTR [rdx+4+rax]
        vmovss  DWORD PTR [rdx+4+rax], xmm0
        cmp     esi, edi
        jle     .L24
        vmulss  xmm3, xmm3, DWORD PTR [rcx+8+rax]
        vaddss  xmm3, xmm3, DWORD PTR [rdx+8+rax]
        vmovss  DWORD PTR [rdx+8+rax], xmm3
.L24:
        vzeroupper
        ret
.L16:
        mov     esi, esi
        xor     eax, eax
        sal     rsi, 2
.L20:
        vmulss  xmm0, xmm3, DWORD PTR [rcx+rax]
        vaddss  xmm0, xmm0, DWORD PTR [rdx+rax]
        vmovss  DWORD PTR [rdx+rax], xmm0
        add     rax, 4
        cmp     rsi, rax
        jne     .L20
        vzeroupper
        ret
.L21:
        xor     eax, eax
        xor     edi, edi
        jmp     .L17
