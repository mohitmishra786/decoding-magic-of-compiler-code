# GCC 16.2.0, x86-64
# gcc -std=c17 -O2 -S -masm=intel c/dead.c
set_around_call:
        push    rbx
        mov     rbx, rdi
        mov     DWORD PTR [rdi], 1
        call    report
        mov     DWORD PTR [rbx], 2
        pop     rbx
        ret
