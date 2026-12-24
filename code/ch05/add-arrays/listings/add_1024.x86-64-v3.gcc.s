# GCC 16.2.0, x86-64-v3
# gcc -std=c17 -O3 -march=x86-64-v3 -S -masm=intel c/add.c
add_1024:
        xor     eax, eax
.L32:
        vmovups ymm0, YMMWORD PTR [rsi+rax]
        vaddps  ymm0, ymm0, YMMWORD PTR [rdx+rax]
        vmovups YMMWORD PTR [rdi+rax], ymm0
        add     rax, 32
        cmp     rax, 4096
        jne     .L32
        vzeroupper
        ret
