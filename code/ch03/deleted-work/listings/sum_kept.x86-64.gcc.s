# GCC 16.2.0, x86-64
# gcc -std=c17 -O2 -S -masm=intel c/work.c
sum_kept:
        test    esi, esi
        jle     .L11
        mov     esi, esi
        xor     eax, eax
        lea     rdx, [rdi+rsi*4]
.L10:
        add     eax, DWORD PTR [rdi]
        add     rdi, 4
        cmp     rdi, rdx
        jne     .L10
        ret
.L11:
        xor     eax, eax
        ret
