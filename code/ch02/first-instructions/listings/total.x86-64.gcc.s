# GCC 16.2.0, x86-64
# gcc -std=c17 -O2 -S -masm=intel c/ops.c
total:
        test    esi, esi
        jle     .L17
        mov     esi, esi
        xor     eax, eax
        lea     rdx, [rdi+rsi*4]
.L16:
        add     eax, DWORD PTR [rdi]
        add     rdi, 4
        cmp     rdi, rdx
        jne     .L16
        ret
.L17:
        xor     eax, eax
        ret
