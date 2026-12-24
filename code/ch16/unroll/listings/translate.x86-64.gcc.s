# GCC 16.2.0, x86-64
# gcc -std=c17 -O2 -S -masm=intel c/unroll.c
translate:
        mov     r8, rsi
        mov     rsi, rdx
        test    rdx, rdx
        je      .L1
        xor     eax, eax
.L3:
        movzx   edx, BYTE PTR [r8+rax]
        movzx   edx, BYTE PTR [rcx+rdx]
        mov     BYTE PTR [rdi+rax], dl
        add     rax, 1
        cmp     rsi, rax
        jne     .L3
.L1:
        ret
