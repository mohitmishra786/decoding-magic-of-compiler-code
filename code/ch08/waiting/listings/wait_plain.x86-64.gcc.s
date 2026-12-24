# GCC 16.2.0, x86-64
# gcc -std=c17 -O2 -S -masm=intel c/wait.c
wait_plain:
        mov     eax, DWORD PTR [rdi]
        test    eax, eax
        je      .L3
        ret
.L3:
        jmp     .L3
