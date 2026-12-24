# GCC 16.2.0, x86-64
# gcc -std=c17 -O3 -S -masm=intel c/add.c
add_1024:
        xor     eax, eax
.L35:
        movups  xmm0, XMMWORD PTR [rdx+rax]
        movups  xmm1, XMMWORD PTR [rsi+rax]
        addps   xmm0, xmm1
        movups  XMMWORD PTR [rdi+rax], xmm0
        add     rax, 16
        cmp     rax, 4096
        jne     .L35
        ret
