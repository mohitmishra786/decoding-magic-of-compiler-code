# GCC 16.2.0, x86-64
# gcc -std=c17 -O2 -S -masm=intel c/add.c
add_twice:
        mov     eax, DWORD PTR [rdx]
        add     DWORD PTR [rdi], eax
        mov     eax, DWORD PTR [rdx]
        add     DWORD PTR [rsi], eax
        ret
