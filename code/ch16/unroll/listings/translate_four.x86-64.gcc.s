# GCC 16.2.0, x86-64
# gcc -std=c17 -O2 -S -masm=intel c/unroll.c
translate_four:
        mov     r9, rdx
        test    rdx, rdx
        je      .L9
        xor     eax, eax
        and     edx, 3
        je      .L11
        cmp     rdx, 1
        je      .L24
        cmp     rdx, 2
        je      .L25
        movzx   edx, BYTE PTR [rsi]
        mov     eax, 1
        movzx   edx, BYTE PTR [rcx+rdx]
        mov     BYTE PTR [rdi], dl
.L25:
        movzx   edx, BYTE PTR [rsi+rax]
        movzx   edx, BYTE PTR [rcx+rdx]
        mov     BYTE PTR [rdi+rax], dl
        add     rax, 1
.L24:
        movzx   edx, BYTE PTR [rsi+rax]
        movzx   edx, BYTE PTR [rcx+rdx]
        mov     BYTE PTR [rdi+rax], dl
        add     rax, 1
        cmp     r9, rax
        je      .L31
.L11:
        movzx   edx, BYTE PTR [rsi+rax]
        movzx   edx, BYTE PTR [rcx+rdx]
        mov     BYTE PTR [rdi+rax], dl
        movzx   edx, BYTE PTR [rsi+1+rax]
        movzx   edx, BYTE PTR [rcx+rdx]
        mov     BYTE PTR [rdi+1+rax], dl
        movzx   edx, BYTE PTR [rsi+2+rax]
        movzx   edx, BYTE PTR [rcx+rdx]
        mov     BYTE PTR [rdi+2+rax], dl
        movzx   edx, BYTE PTR [rsi+3+rax]
        movzx   edx, BYTE PTR [rcx+rdx]
        mov     BYTE PTR [rdi+3+rax], dl
        add     rax, 4
        cmp     r9, rax
        jne     .L11
.L9:
        ret
.L31:
        ret
