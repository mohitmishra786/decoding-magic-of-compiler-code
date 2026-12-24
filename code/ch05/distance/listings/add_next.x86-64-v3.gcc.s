# GCC 16.2.0, x86-64-v3
# gcc -std=c17 -O3 -march=x86-64-v3 -S -masm=intel c/distance.c
add_next:
        cmp     esi, 1
        jle     .L24
        lea     eax, [rsi-2]
        cmp     eax, 6
        jbe     .L21
        lea     r8d, [rsi-1]
        mov     rax, rdi
        mov     ecx, r8d
        shr     ecx, 3
        mov     edx, ecx
        sal     rdx, 5
        add     rdx, rdi
.L19:
        vmovdqu ymm0, YMMWORD PTR [rax+4]
        vpaddd  ymm0, ymm0, YMMWORD PTR [rax]
        add     rax, 32
        vmovdqu YMMWORD PTR [rax-32], ymm0
        cmp     rax, rdx
        jne     .L19
        lea     eax, [0+rcx*8]
        cmp     r8d, eax
        je      .L23
        mov     ecx, eax
        vzeroupper
.L18:
        mov     edx, esi
        sub     edx, eax
        lea     r8d, [rdx-2]
        cmp     r8d, 2
        jbe     .L20
        vmovdqu xmm0, XMMWORD PTR [rdi+rax*4]
        vpaddd  xmm0, xmm0, XMMWORD PTR [rdi+4+rax*4]
        sub     edx, 1
        vmovdqu XMMWORD PTR [rdi+rax*4], xmm0
        mov     eax, edx
        and     eax, -4
        and     edx, 3
        je      .L24
        add     ecx, eax
.L20:
        movsxd  rax, ecx
        sub     esi, 1
        lea     r9d, [rcx+1]
        sal     rax, 2
        mov     edx, DWORD PTR [rdi+4+rax]
        add     DWORD PTR [rdi+rax], edx
        cmp     esi, r9d
        jle     .L24
        mov     r9d, DWORD PTR [rdi+8+rax]
        add     ecx, 2
        add     edx, r9d
        mov     DWORD PTR [rdi+4+rax], edx
        cmp     ecx, esi
        jge     .L24
        add     r9d, DWORD PTR [rdi+12+rax]
        mov     DWORD PTR [rdi+8+rax], r9d
        ret
.L23:
        vzeroupper
.L24:
        ret
.L21:
        xor     eax, eax
        xor     ecx, ecx
        jmp     .L18
