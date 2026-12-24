# GCC 16.2.0, x86-64-v3
# gcc -std=c17 -O3 -march=x86-64-v3 -S -masm=intel c/add.c
add_arrays:
        test    ecx, ecx
        jle     .L19
        lea     r8d, [rcx-1]
        mov     r9d, ecx
        cmp     r8d, 2
        jbe     .L3
        lea     rax, [rdi-4]
        mov     r10, rax
        sub     r10, rsi
        cmp     r10, 24
        jbe     .L3
        sub     rax, rdx
        cmp     rax, 24
        jbe     .L3
        cmp     r8d, 6
        jbe     .L8
        shr     r9d, 3
        xor     eax, eax
        mov     r8d, r9d
        sal     r8, 5
.L5:
        vmovups ymm0, YMMWORD PTR [rdx+rax]
        vaddps  ymm0, ymm0, YMMWORD PTR [rsi+rax]
        vmovups YMMWORD PTR [rdi+rax], ymm0
        add     rax, 32
        cmp     r8, rax
        jne     .L5
        lea     eax, [0+r9*8]
        cmp     ecx, eax
        je      .L17
        mov     r9d, ecx
        mov     r8d, eax
        sub     r9d, eax
        lea     r10d, [r9-1]
        cmp     r10d, 2
        jbe     .L21
        vzeroupper
.L4:
        vmovups xmm0, XMMWORD PTR [rdx+rax*4]
        vaddps  xmm0, xmm0, XMMWORD PTR [rsi+rax*4]
        vmovups XMMWORD PTR [rdi+rax*4], xmm0
        mov     eax, r9d
        and     eax, -4
        and     r9d, 3
        je      .L19
        add     r8d, eax
.L6:
        mov     eax, r8d
        lea     r9d, [r8+1]
        vmovss  xmm0, DWORD PTR [rsi+rax*4]
        vaddss  xmm0, xmm0, DWORD PTR [rdx+rax*4]
        vmovss  DWORD PTR [rdi+rax*4], xmm0
        cmp     ecx, r9d
        jle     .L19
        vmovss  xmm0, DWORD PTR [rsi+4+rax*4]
        vaddss  xmm0, xmm0, DWORD PTR [rdx+4+rax*4]
        add     r8d, 2
        vmovss  DWORD PTR [rdi+4+rax*4], xmm0
        cmp     ecx, r8d
        jle     .L19
        vmovss  xmm0, DWORD PTR [rsi+8+rax*4]
        vaddss  xmm0, xmm0, DWORD PTR [rdx+8+rax*4]
        vmovss  DWORD PTR [rdi+8+rax*4], xmm0
        ret
.L17:
        vzeroupper
.L19:
        ret
.L21:
        vzeroupper
        jmp     .L6
.L3:
        mov     ecx, ecx
        xor     eax, eax
        sal     rcx, 2
.L7:
        vmovss  xmm0, DWORD PTR [rsi+rax]
        vaddss  xmm0, xmm0, DWORD PTR [rdx+rax]
        vmovss  DWORD PTR [rdi+rax], xmm0
        add     rax, 4
        cmp     rcx, rax
        jne     .L7
        ret
.L8:
        xor     eax, eax
        xor     r8d, r8d
        jmp     .L4
