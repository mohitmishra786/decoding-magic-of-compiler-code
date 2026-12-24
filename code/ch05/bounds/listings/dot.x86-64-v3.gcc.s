# GCC 16.2.0, x86-64-v3
# gcc -std=c17 -O3 -march=x86-64-v3 -S -masm=intel c/dot.c
dot:
        mov     r8d, edx
        test    edx, edx
        jle     .L6
        lea     eax, [rdx-1]
        vpxor   xmm1, xmm1, xmm1
        cmp     eax, 6
        jbe     .L7
        mov     ecx, edx
        xor     eax, eax
        shr     ecx, 3
        mov     edx, ecx
        sal     rdx, 5
.L4:
        vmovdqu ymm0, YMMWORD PTR [rsi+rax]
        vpmulld ymm0, ymm0, YMMWORD PTR [rdi+rax]
        add     rax, 32
        vpaddd  ymm1, ymm1, ymm0
        cmp     rdx, rax
        jne     .L4
        vextracti128 xmm0, ymm1, 0x1
        lea     edx, [0+rcx*8]
        vpaddd  xmm0, xmm0, xmm1
        vpsrldq xmm1, xmm0, 8
        vpaddd  xmm1, xmm0, xmm1
        vpsrldq xmm2, xmm1, 4
        vpaddd  xmm1, xmm1, xmm2
        vmovd   eax, xmm1
        cmp     r8d, edx
        je      .L9
        mov     ecx, edx
        vmovdqa xmm1, xmm0
        vzeroupper
.L3:
        mov     r9d, r8d
        sub     r9d, edx
        lea     r10d, [r9-1]
        cmp     r10d, 2
        jbe     .L5
        vmovdqu xmm0, XMMWORD PTR [rsi+rdx*4]
        vpmulld xmm0, xmm0, XMMWORD PTR [rdi+rdx*4]
        vpaddd  xmm0, xmm0, xmm1
        mov     edx, r9d
        vpsrldq xmm1, xmm0, 8
        and     edx, -4
        and     r9d, 3
        vpaddd  xmm0, xmm0, xmm1
        vpsrldq xmm1, xmm0, 4
        vpaddd  xmm0, xmm0, xmm1
        vmovd   eax, xmm0
        je      .L1
        add     ecx, edx
.L5:
        mov     edx, ecx
        mov     r9d, DWORD PTR [rdi+rdx*4]
        imul    r9d, DWORD PTR [rsi+rdx*4]
        add     eax, r9d
        lea     r9d, [rcx+1]
        cmp     r8d, r9d
        jle     .L1
        mov     r9d, DWORD PTR [rsi+4+rdx*4]
        imul    r9d, DWORD PTR [rdi+4+rdx*4]
        add     ecx, 2
        add     eax, r9d
        cmp     r8d, ecx
        jle     .L1
        mov     ecx, DWORD PTR [rdi+8+rdx*4]
        imul    ecx, DWORD PTR [rsi+8+rdx*4]
        add     eax, ecx
        ret
.L9:
        vzeroupper
.L1:
        ret
.L6:
        xor     eax, eax
        ret
.L7:
        xor     edx, edx
        xor     ecx, ecx
        xor     eax, eax
        jmp     .L3
