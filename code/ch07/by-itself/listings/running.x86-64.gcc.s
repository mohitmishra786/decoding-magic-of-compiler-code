# GCC 16.2.0, x86-64
# gcc -std=c17 -O2 -ftree-parallelize-loops=4 -S -masm=intel c/alone.c
running:
        test    edx, edx
        jle     .L15
        mov     edx, edx
        xor     eax, eax
        pxor    xmm0, xmm0
        sal     rdx, 2
.L17:
        addss   xmm0, DWORD PTR [rsi+rax]
        movss   DWORD PTR [rdi+rax], xmm0
        add     rax, 4
        cmp     rdx, rax
        jne     .L17
.L15:
        ret
