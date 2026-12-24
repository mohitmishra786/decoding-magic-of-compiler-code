# GCC 16.2.0, x86-64-v3
# gcc -std=c17 -O3 -march=x86-64-v3 -S -masm=intel c/saxpy.c
scatter:
        mov     r8, rdx
        test    ecx, ecx
        jle     .L54
        mov     ecx, ecx
        xor     eax, eax
        sal     rcx, 2
.L52:
        movsxd  rdx, DWORD PTR [r8+rax]
        vmovss  xmm0, DWORD PTR [rdi+rdx*4]
        vaddss  xmm0, xmm0, DWORD PTR [rsi+rax]
        add     rax, 4
        vmovss  DWORD PTR [rdi+rdx*4], xmm0
        cmp     rax, rcx
        jne     .L52
.L54:
        ret
