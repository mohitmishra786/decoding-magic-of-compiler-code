# GCC 16.2.0, x86-64
# gcc -std=c17 -O2 -S -masm=intel c/unroll.c
translate_8:
        mov     rcx, rdx
        xor     eax, eax
.L33:
        movzx   edx, BYTE PTR [rsi+rax]
        movzx   edx, BYTE PTR [rcx+rdx]
        mov     BYTE PTR [rdi+rax], dl
        add     rax, 1
        cmp     rax, 8
        jne     .L33
        ret
