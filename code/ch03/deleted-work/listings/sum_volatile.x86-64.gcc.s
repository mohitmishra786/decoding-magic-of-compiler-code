# GCC 16.2.0, x86-64
# gcc -std=c17 -O2 -S -masm=intel c/work.c
sum_volatile:
        mov     DWORD PTR [rsp-4], 0
        test    esi, esi
        jle     .L13
        mov     esi, esi
        lea     rdx, [rdi+rsi*4]
.L15:
        mov     eax, DWORD PTR [rdi]
        add     rdi, 4
        add     DWORD PTR [rsp-4], eax
        cmp     rdi, rdx
        jne     .L15
.L13:
        ret
