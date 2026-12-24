# GCC 16.2.0, x86-64-v3
# gcc -std=c17 -O3 -march=x86-64-v3 -S -masm=intel c/sum.c
sum_int:
        test    esi, esi
        jle     .L6
        lea     eax, [rsi-1]
        vpxor   xmm0, xmm0, xmm0
        cmp     eax, 6
        jbe     .L7
        mov     ecx, esi
        mov     rax, rdi
        shr     ecx, 3
        mov     edx, ecx
        sal     rdx, 5
        add     rdx, rdi
.L4:
        vpaddd  ymm0, ymm0, YMMWORD PTR [rax]
        add     rax, 32
        cmp     rdx, rax
        jne     .L4
        vextracti128 xmm1, ymm0, 0x1
        lea     eax, [0+rcx*8]
        vpaddd  xmm1, xmm1, xmm0
        vpsrldq xmm0, xmm1, 8
        vpaddd  xmm0, xmm1, xmm0
        vpsrldq xmm2, xmm0, 4
        vpaddd  xmm0, xmm0, xmm2
        vmovd   r8d, xmm0
        cmp     esi, eax
        je      .L9
        mov     edx, eax
        vzeroupper
.L3:
        mov     ecx, esi
        sub     ecx, eax
        lea     r8d, [rcx-1]
        cmp     r8d, 2
        jbe     .L5
        vpaddd  xmm1, xmm1, XMMWORD PTR [rdi+rax*4]
        mov     eax, ecx
        and     eax, -4
        and     ecx, 3
        vpsrldq xmm0, xmm1, 8
        vpaddd  xmm1, xmm1, xmm0
        vpsrldq xmm0, xmm1, 4
        vpaddd  xmm0, xmm1, xmm0
        vmovd   r8d, xmm0
        je      .L1
        add     edx, eax
.L5:
        mov     eax, edx
        lea     ecx, [rdx+1]
        vmovd   xmm1, DWORD PTR [rdi+rax*4]
        vpaddd  xmm0, xmm0, xmm1
        vmovd   r8d, xmm0
        cmp     esi, ecx
        jle     .L1
        vmovd   xmm1, DWORD PTR [rdi+4+rax*4]
        add     edx, 2
        vpaddd  xmm0, xmm0, xmm1
        vmovd   r8d, xmm0
        cmp     esi, edx
        jle     .L1
        vmovd   xmm1, DWORD PTR [rdi+8+rax*4]
        vpaddd  xmm0, xmm0, xmm1
        vmovd   r8d, xmm0
.L1:
        mov     eax, r8d
        ret
.L6:
        xor     r8d, r8d
        mov     eax, r8d
        ret
.L9:
        mov     eax, r8d
        vzeroupper
        ret
.L7:
        vmovdqa xmm1, xmm0
        xor     eax, eax
        vpxor   xmm0, xmm0, xmm0
        xor     edx, edx
        jmp     .L3
