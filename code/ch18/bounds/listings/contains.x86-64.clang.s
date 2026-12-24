# Clang 23.1.8, x86-64
# clang -std=c17 -O2 -S -masm=intel c/bounds.c
contains:
        movd    xmm0, edi
        pshufd  xmm0, xmm0, 0
        pcmpeqd xmm0, xmmword ptr [rip + codes]
        movmskps ecx, xmm0
        mov     eax, 1
        test    ecx, ecx
        je      .LBB0_1
        ret
.LBB0_1:
        xor     eax, eax
        cmp     dword ptr [rip + codes+16], edi
        sete    al
        ret
