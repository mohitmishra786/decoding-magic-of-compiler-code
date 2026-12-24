# GCC 16.2.0, x86-64-v3
# gcc -std=c17 -O3 -march=x86-64-v3 -S -masm=intel c/add.c
add_apart:
        mov     r9d, ecx
        test    ecx, ecx
        jle     .L30
        lea     eax, [rcx-1]
        cmp     eax, 6
        jbe     .L27
        mov     r8d, ecx
        xor     eax, eax
        shr     r8d, 3
        mov     ecx, r8d
        sal     rcx, 5
.L25:
        vmovups ymm0, YMMWORD PTR [rdx+rax]
        vaddps  ymm0, ymm0, YMMWORD PTR [rsi+rax]
        vmovups YMMWORD PTR [rdi+rax], ymm0
        add     rax, 32
        cmp     rcx, rax
        jne     .L25
        lea     eax, [0+r8*8]
        cmp     r9d, eax
        je      .L29
        mov     ecx, eax
        vzeroupper
.L24:
        mov     r8d, r9d
        sub     r8d, eax
        lea     r10d, [r8-1]
        cmp     r10d, 2
        jbe     .L26
        vmovups xmm0, XMMWORD PTR [rdx+rax*4]
        vaddps  xmm0, xmm0, XMMWORD PTR [rsi+rax*4]
        vmovups XMMWORD PTR [rdi+rax*4], xmm0
        mov     eax, r8d
        and     eax, -4
        and     r8d, 3
        je      .L30
        add     ecx, eax
.L26:
        mov     eax, ecx
        lea     r8d, [rcx+1]
        vmovss  xmm0, DWORD PTR [rsi+rax*4]
        vaddss  xmm0, xmm0, DWORD PTR [rdx+rax*4]
        vmovss  DWORD PTR [rdi+rax*4], xmm0
        cmp     r9d, r8d
        jle     .L30
        vmovss  xmm0, DWORD PTR [rsi+4+rax*4]
        vaddss  xmm0, xmm0, DWORD PTR [rdx+4+rax*4]
        add     ecx, 2
        vmovss  DWORD PTR [rdi+4+rax*4], xmm0
        cmp     r9d, ecx
        jle     .L30
        vmovss  xmm0, DWORD PTR [rsi+8+rax*4]
        vaddss  xmm0, xmm0, DWORD PTR [rdx+8+rax*4]
        vmovss  DWORD PTR [rdi+8+rax*4], xmm0
        ret
.L29:
        vzeroupper
.L30:
        ret
.L27:
        xor     eax, eax
        xor     ecx, ecx
        jmp     .L24
