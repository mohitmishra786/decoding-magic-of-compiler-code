# GCC 16.2.0, x86-64-v3
# gcc -std=c17 -O3 -march=x86-64-v3 -S -masm=intel c/helper.c
adjust_here:
        test    esi, esi
        jle     .L9
        lea     eax, [rsi-1]
        cmp     eax, 6
        jbe     .L6
        mov     ecx, esi
        mov     rax, rdi
        shr     ecx, 3
        mov     edx, ecx
        sal     rdx, 5
        add     rdx, rdi
.L4:
        vmovdqu ymm1, YMMWORD PTR [rax]
        add     rax, 32
        vpsrld  ymm0, ymm1, 2
        vpaddd  ymm0, ymm0, ymm1
        vmovdqu YMMWORD PTR [rax-32], ymm0
        cmp     rdx, rax
        jne     .L4
        lea     eax, [0+rcx*8]
        cmp     esi, eax
        je      .L8
        mov     edx, eax
        vzeroupper
.L3:
        mov     ecx, esi
        sub     ecx, eax
        lea     r8d, [rcx-1]
        cmp     r8d, 2
        jbe     .L5
        vmovdqu xmm1, XMMWORD PTR [rdi+rax*4]
        vpsrld  xmm0, xmm1, 2
        vpaddd  xmm0, xmm0, xmm1
        vmovdqu XMMWORD PTR [rdi+rax*4], xmm0
        mov     eax, ecx
        and     eax, -4
        and     ecx, 3
        je      .L9
        add     edx, eax
.L5:
        mov     eax, edx
        sal     rax, 2
        mov     r9d, DWORD PTR [rdi+rax]
        mov     ecx, r9d
        shr     ecx, 2
        add     ecx, r9d
        mov     DWORD PTR [rdi+rax], ecx
        lea     ecx, [rdx+1]
        cmp     esi, ecx
        jle     .L9
        mov     r9d, DWORD PTR [rdi+4+rax]
        add     edx, 2
        mov     ecx, r9d
        shr     ecx, 2
        add     ecx, r9d
        mov     DWORD PTR [rdi+4+rax], ecx
        cmp     esi, edx
        jle     .L9
        lea     rdx, [rdi+8+rax]
        mov     ecx, DWORD PTR [rdx]
        mov     eax, ecx
        shr     eax, 2
        add     eax, ecx
        mov     DWORD PTR [rdx], eax
        ret
.L8:
        vzeroupper
.L9:
        ret
.L6:
        xor     eax, eax
        xor     edx, edx
        jmp     .L3
