# GCC 16.2.0, x86-64
# gcc -std=c17 -O2 -S -masm=intel c/work.c
sum_returned:
        test    esi, esi
        jle     .L6
        mov     esi, esi
        xor     eax, eax
        lea     rdx, [rdi+rsi*4]
.L5:
        add     eax, DWORD PTR [rdi]
        add     rdi, 4
        cmp     rdi, rdx
        jne     .L5
        ret
.L6:
        xor     eax, eax
        ret
