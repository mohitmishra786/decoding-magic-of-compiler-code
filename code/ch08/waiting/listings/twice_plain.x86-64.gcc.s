# GCC 16.2.0, x86-64
# gcc -std=c17 -O2 -S -masm=intel c/wait.c
twice_plain:
        mov     eax, DWORD PTR [rdi]
        add     eax, eax
        ret
