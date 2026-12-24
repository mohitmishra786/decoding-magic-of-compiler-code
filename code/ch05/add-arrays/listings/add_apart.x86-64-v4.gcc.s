# GCC 16.2.0, x86-64-v4
# gcc -std=c17 -O3 -march=x86-64-v4 -S -masm=intel c/add.c
add_apart:
        mov     r9d, ecx
        test    ecx, ecx
        jle     .L42
        lea     eax, [rcx-1]
        cmp     eax, 14
        jbe     .L32
        mov     r8d, ecx
        xor     eax, eax
        shr     r8d, 4
        mov     ecx, r8d
        sal     rcx, 6
.L30:
        vmovups zmm0, ZMMWORD PTR [rdx+rax]
        vaddps  zmm0, zmm0, ZMMWORD PTR [rsi+rax]
        vmovups ZMMWORD PTR [rdi+rax], zmm0
        add     rax, 64
        cmp     rcx, rax
        jne     .L30
        mov     eax, r8d
        sal     eax, 4
        cmp     r9d, eax
        je      .L41
        mov     ecx, eax
.L29:
        mov     r8d, r9d
        sub     r8d, eax
        lea     r10d, [r8-1]
        cmp     r10d, 6
        jbe     .L31
        vmovups ymm0, YMMWORD PTR [rdx+rax*4]
        vaddps  ymm0, ymm0, YMMWORD PTR [rsi+rax*4]
        vmovups YMMWORD PTR [rdi+rax*4], ymm0
        mov     eax, r8d
        and     eax, -8
        and     r8d, 7
        je      .L41
        add     ecx, eax
.L31:
        mov     eax, ecx
        lea     r8d, [rcx+1]
        vmovss  xmm0, DWORD PTR [rsi+rax*4]
        vaddss  xmm0, xmm0, DWORD PTR [rdx+rax*4]
        vmovss  DWORD PTR [rdi+rax*4], xmm0
        cmp     r9d, r8d
        jle     .L41
        vmovss  xmm0, DWORD PTR [rsi+4+rax*4]
        vaddss  xmm0, xmm0, DWORD PTR [rdx+4+rax*4]
        lea     r8d, [rcx+2]
        vmovss  DWORD PTR [rdi+4+rax*4], xmm0
        cmp     r9d, r8d
        jle     .L41
        vmovss  xmm0, DWORD PTR [rsi+8+rax*4]
        vaddss  xmm0, xmm0, DWORD PTR [rdx+8+rax*4]
        lea     r8d, [rcx+3]
        vmovss  DWORD PTR [rdi+8+rax*4], xmm0
        cmp     r9d, r8d
        jle     .L41
        vmovss  xmm0, DWORD PTR [rsi+12+rax*4]
        vaddss  xmm0, xmm0, DWORD PTR [rdx+12+rax*4]
        lea     r8d, [rcx+4]
        vmovss  DWORD PTR [rdi+12+rax*4], xmm0
        cmp     r9d, r8d
        jle     .L41
        vmovss  xmm0, DWORD PTR [rsi+16+rax*4]
        vaddss  xmm0, xmm0, DWORD PTR [rdx+16+rax*4]
        lea     r8d, [rcx+5]
        vmovss  DWORD PTR [rdi+16+rax*4], xmm0
        cmp     r9d, r8d
        jle     .L41
        vmovss  xmm0, DWORD PTR [rsi+20+rax*4]
        vaddss  xmm0, xmm0, DWORD PTR [rdx+20+rax*4]
        add     ecx, 6
        vmovss  DWORD PTR [rdi+20+rax*4], xmm0
        cmp     r9d, ecx
        jle     .L41
        vmovss  xmm0, DWORD PTR [rsi+24+rax*4]
        vaddss  xmm0, xmm0, DWORD PTR [rdx+24+rax*4]
        vmovss  DWORD PTR [rdi+24+rax*4], xmm0
        vzeroupper
        ret
.L41:
        vzeroupper
.L42:
        ret
.L32:
        xor     eax, eax
        xor     ecx, ecx
        jmp     .L29
