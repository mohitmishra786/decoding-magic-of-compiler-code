# GCC 16.2.0, x86-64
# gcc -std=c17 -O2 -S -masm=intel c/levels.c
add_1024:
        xor     eax, eax
.L11:
        movdqu  xmm0, XMMWORD PTR [rdi+rax]
        movdqu  xmm1, XMMWORD PTR [rsi+rax]
        paddd   xmm0, xmm1
        movups  XMMWORD PTR [rdi+rax], xmm0
        add     rax, 16
        cmp     rax, 4096
        jne     .L11
        ret
