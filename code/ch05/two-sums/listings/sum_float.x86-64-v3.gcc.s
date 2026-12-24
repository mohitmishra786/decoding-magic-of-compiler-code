# GCC 16.2.0, x86-64-v3
# gcc -std=c17 -O3 -march=x86-64-v3 -S -masm=intel c/sum.c
sum_float:
        test    esi, esi
        jle     .L15
        lea     eax, [rsi-1]
        cmp     eax, 6
        jbe     .L16
        mov     ecx, esi
        mov     rax, rdi
        vxorps  xmm0, xmm0, xmm0
        shr     ecx, 3
        mov     edx, ecx
        sal     rdx, 5
        add     rdx, rdi
.L14:
        vaddss  xmm0, xmm0, DWORD PTR [rax]
        add     rax, 32
        vaddss  xmm0, xmm0, DWORD PTR [rax-28]
        vaddss  xmm0, xmm0, DWORD PTR [rax-24]
        vaddss  xmm0, xmm0, DWORD PTR [rax-20]
        vaddss  xmm0, xmm0, DWORD PTR [rax-16]
        vaddss  xmm0, xmm0, DWORD PTR [rax-12]
        vaddss  xmm0, xmm0, DWORD PTR [rax-8]
        vaddss  xmm0, xmm0, DWORD PTR [rax-4]
        cmp     rax, rdx
        jne     .L14
        lea     eax, [0+rcx*8]
        cmp     esi, eax
        je      .L11
.L13:
        mov     edx, eax
        lea     ecx, [rax+1]
        vaddss  xmm0, xmm0, DWORD PTR [rdi+rdx*4]
        cmp     esi, ecx
        jle     .L11
        lea     ecx, [rax+2]
        vaddss  xmm0, xmm0, DWORD PTR [rdi+4+rdx*4]
        cmp     esi, ecx
        jle     .L11
        lea     ecx, [rax+3]
        vaddss  xmm0, xmm0, DWORD PTR [rdi+8+rdx*4]
        cmp     esi, ecx
        jle     .L11
        lea     ecx, [rax+4]
        vaddss  xmm0, xmm0, DWORD PTR [rdi+12+rdx*4]
        cmp     esi, ecx
        jle     .L11
        lea     ecx, [rax+5]
        vaddss  xmm0, xmm0, DWORD PTR [rdi+16+rdx*4]
        cmp     esi, ecx
        jle     .L11
        add     eax, 6
        vaddss  xmm0, xmm0, DWORD PTR [rdi+20+rdx*4]
        cmp     esi, eax
        jle     .L11
        vaddss  xmm0, xmm0, DWORD PTR [rdi+24+rdx*4]
        ret
.L15:
        vxorps  xmm0, xmm0, xmm0
.L11:
        ret
.L16:
        xor     eax, eax
        vxorps  xmm0, xmm0, xmm0
        jmp     .L13
