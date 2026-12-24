# GCC 16.2.0, x86-64
# gcc -std=c17 -O2 -S -masm=intel c/clones.c
two_files:
        mov     edi, DWORD PTR [rdi]
        call    weight.isra.0
        mov     edi, DWORD PTR [rsi]
        mov     edx, eax
        call    weight.isra.0
        add     eax, edx
        ret
