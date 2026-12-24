# GCC 16.2.0, x86-64
# gcc -std=c17 -O2 -S -masm=intel c/shift.c
bit:
        mov     ecx, edi
        mov     eax, 1
        sal     eax, cl
        ret
