# GCC 16.2.0, x86-64
# gcc -std=c17 -O2 -S -masm=intel c/wait.c
wait_atomic:
.L10:
        mov     eax, DWORD PTR [rdi]
        test    eax, eax
        je      .L10
        ret
