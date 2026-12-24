# GCC 16.2.0, x86-64
# gcc -std=c17 -O2 -S -masm=intel c/idioms.c
ones:
        test    rsi, rsi
        je      .L6
        lea     rax, [rdi+rsi*4]
        and     esi, 1
        je      .L8
        mov     DWORD PTR [rdi], 1
        add     rdi, 4
        cmp     rdi, rax
        je      .L18
.L8:
        mov     DWORD PTR [rdi], 1
        add     rdi, 8
        mov     DWORD PTR [rdi-4], 1
        cmp     rdi, rax
        jne     .L8
.L6:
        ret
.L18:
        ret
