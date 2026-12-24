# GCC 16.2.0, x86-64-v3
# gcc -std=c17 -O3 -fopenmp-simd -march=x86-64-v3 -S -masm=intel \
#   c/sum.c
sum_reordered:
        push    rbp
        vpxor   xmm0, xmm0, xmm0
        mov     rbp, rsp
        and     rsp, -32
        vmovdqa YMMWORD PTR [rsp-32], ymm0
        test    esi, esi
        jle     .L19
        lea     eax, [rsi-1]
        cmp     eax, 6
        jbe     .L29
        mov     ecx, esi
        mov     rax, rdi
        shr     ecx, 3
        mov     edx, ecx
        sal     rdx, 5
        add     rdx, rdi
.L21:
        vaddps  ymm0, ymm0, YMMWORD PTR [rax]
        add     rax, 32
        cmp     rax, rdx
        jne     .L21
        lea     eax, [0+rcx*8]
        vmovaps YMMWORD PTR [rsp-32], ymm0
        cmp     esi, eax
        je      .L19
.L20:
        mov     edx, eax
        lea     ecx, [rax+1]
        vmovss  xmm0, DWORD PTR [rdi+rdx*4]
        vaddss  xmm0, xmm0, DWORD PTR [rsp-32]
        cmp     esi, ecx
        jle     .L33
        lea     ecx, [rax+2]
        vaddss  xmm0, xmm0, DWORD PTR [rdi+4+rdx*4]
        cmp     esi, ecx
        jle     .L33
        lea     ecx, [rax+3]
        vaddss  xmm0, xmm0, DWORD PTR [rdi+8+rdx*4]
        cmp     esi, ecx
        jle     .L33
        lea     ecx, [rax+4]
        vaddss  xmm0, xmm0, DWORD PTR [rdi+12+rdx*4]
        cmp     esi, ecx
        jle     .L33
        lea     ecx, [rax+5]
        vaddss  xmm0, xmm0, DWORD PTR [rdi+16+rdx*4]
        cmp     esi, ecx
        jle     .L33
        add     eax, 6
        vaddss  xmm0, xmm0, DWORD PTR [rdi+20+rdx*4]
        cmp     esi, eax
        jle     .L33
        vaddss  xmm0, xmm0, DWORD PTR [rdi+24+rdx*4]
.L33:
        vmovss  DWORD PTR [rsp-32], xmm0
.L19:
        vxorps  xmm0, xmm0, xmm0
        vaddss  xmm0, xmm0, DWORD PTR [rsp-32]
        vaddss  xmm0, xmm0, DWORD PTR [rsp-28]
        vaddss  xmm0, xmm0, DWORD PTR [rsp-24]
        vaddss  xmm0, xmm0, DWORD PTR [rsp-20]
        vaddss  xmm0, xmm0, DWORD PTR [rsp-16]
        vaddss  xmm0, xmm0, DWORD PTR [rsp-12]
        vaddss  xmm0, xmm0, DWORD PTR [rsp-8]
        vaddss  xmm0, xmm0, DWORD PTR [rsp-4]
        vzeroupper
        leave
        ret
.L29:
        xor     eax, eax
        jmp     .L20
