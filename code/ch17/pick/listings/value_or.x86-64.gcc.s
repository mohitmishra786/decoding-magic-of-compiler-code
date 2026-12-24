# GCC 16.2.0, x86-64
# gcc -std=c17 -O2 -S -masm=intel c/pick.c
value_or:
        mov     eax, esi
        test    rdi, rdi
        je      .L6
        mov     eax, DWORD PTR [rdi]
.L6:
        ret
