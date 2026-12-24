# GCC 16.2.0, x86-64
# gcc -std=c17 -O2 -S -masm=intel c/frame.c
first_of_four:
        sub     rsp, 24
        mov     esi, 4
        mov     rdi, rsp
        call    fill
        mov     eax, DWORD PTR [rsp]
        add     rsp, 24
        ret
