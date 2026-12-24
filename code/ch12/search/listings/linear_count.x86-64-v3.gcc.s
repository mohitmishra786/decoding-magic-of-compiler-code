# GCC 16.2.0, x86-64-v3
# gcc -std=c17 -O3 -march=x86-64-v3 -S -masm=intel c/search.c
linear_count:
        vmovd   xmm3, edx
        mov     r8d, edx
        vpbroadcastd ymm3, xmm3
        test    esi, esi
        jle     .L47
        lea     eax, [rsi-1]
        vpxor   xmm0, xmm0, xmm0
        cmp     eax, 6
        jbe     .L48
        mov     ecx, esi
        vmovdqa ymm2, ymm3
        mov     rax, rdi
        shr     ecx, 3
        mov     edx, ecx
        sal     rdx, 5
        add     rdx, rdi
.L45:
        vpcmpgtd ymm1, ymm2, YMMWORD PTR [rax]
        add     rax, 32
        vpsubd  ymm0, ymm0, ymm1
        cmp     rdx, rax
        jne     .L45
        vextracti128 xmm1, ymm0, 0x1
        lea     edx, [0+rcx*8]
        vpaddd  xmm0, xmm1, xmm0
        vpsrldq xmm1, xmm0, 8
        vpaddd  xmm1, xmm0, xmm1
        vpsrldq xmm2, xmm1, 4
        vpaddd  xmm1, xmm1, xmm2
        vmovd   eax, xmm1
        cmp     esi, edx
        je      .L42
        mov     ecx, edx
.L44:
        mov     r9d, esi
        sub     r9d, edx
        lea     r10d, [r9-1]
        cmp     r10d, 3
        jbe     .L46
        vpcmpgtd xmm3, xmm3, XMMWORD PTR [rdi+rdx*4]
        mov     edx, r9d
        and     edx, -4
        and     r9d, 3
        vpsubd  xmm0, xmm0, xmm3
        vpsrldq xmm1, xmm0, 8
        vpaddd  xmm0, xmm0, xmm1
        vpsrldq xmm1, xmm0, 4
        vpaddd  xmm0, xmm0, xmm1
        vmovd   eax, xmm0
        je      .L42
        add     ecx, edx
.L46:
        mov     edx, ecx
        xor     r9d, r9d
        cmp     DWORD PTR [rdi+rdx*4], r8d
        setl    r9b
        add     eax, r9d
        lea     r9d, [rcx+1]
        cmp     esi, r9d
        jle     .L42
        xor     r9d, r9d
        cmp     r8d, DWORD PTR [rdi+4+rdx*4]
        setg    r9b
        add     eax, r9d
        lea     r9d, [rcx+2]
        cmp     esi, r9d
        jle     .L42
        xor     r9d, r9d
        cmp     r8d, DWORD PTR [rdi+8+rdx*4]
        setg    r9b
        add     ecx, 3
        add     eax, r9d
        cmp     esi, ecx
        jle     .L42
        cmp     r8d, DWORD PTR [rdi+12+rdx*4]
        setg    dl
        movzx   edx, dl
        add     eax, edx
.L42:
        vzeroupper
        ret
.L47:
        xor     eax, eax
        vzeroupper
        ret
.L48:
        xor     edx, edx
        xor     ecx, ecx
        xor     eax, eax
        jmp     .L44
