# GCC 16.2.0, x86-64-v3
# gcc -std=c17 -O3 -march=x86-64-v3 -S -masm=intel c/distance.c
add_8_back:
        cmp     esi, 8
        jle     .L15
        lea     eax, [rsi-9]
        cmp     eax, 6
        jbe     .L12
        mov     eax, esi
        vmovdqu ymm0, YMMWORD PTR [rdi]
        lea     r8d, [rsi-8]
        shr     eax, 3
        lea     edx, [rax-1]
        mov     rax, rdi
        mov     rcx, rdx
        sal     rdx, 5
        add     rdx, rdi
.L10:
        vpaddd  ymm0, ymm0, YMMWORD PTR [rax+32]
        add     rax, 32
        vmovdqu YMMWORD PTR [rax], ymm0
        cmp     rax, rdx
        jne     .L10
        lea     eax, [0+rcx*8]
        cmp     r8d, eax
        je      .L14
        lea     edx, [rax+8]
        vzeroupper
.L9:
        mov     ecx, esi
        sub     ecx, eax
        lea     r8d, [rcx-9]
        cmp     r8d, 2
        jbe     .L11
        lea     r8d, [rax+8]
        lea     eax, [rcx-8]
        vmovdqu xmm0, XMMWORD PTR [rdi+r8*4]
        vpaddd  xmm0, xmm0, XMMWORD PTR [rdi-32+r8*4]
        and     eax, -4
        and     ecx, 3
        vmovdqu XMMWORD PTR [rdi+r8*4], xmm0
        je      .L15
        add     edx, eax
.L11:
        mov     eax, edx
        mov     ecx, DWORD PTR [rdi-32+rax*4]
        add     DWORD PTR [rdi+rax*4], ecx
        lea     eax, [rdx+1]
        cmp     esi, eax
        jle     .L15
        add     edx, 2
        mov     ecx, DWORD PTR [rdi-32+rax*4]
        add     DWORD PTR [rdi+rax*4], ecx
        cmp     esi, edx
        jle     .L15
        mov     eax, DWORD PTR [rdi-32+rdx*4]
        add     DWORD PTR [rdi+rdx*4], eax
        ret
.L14:
        vzeroupper
.L15:
        ret
.L12:
        xor     eax, eax
        mov     edx, 8
        jmp     .L9
