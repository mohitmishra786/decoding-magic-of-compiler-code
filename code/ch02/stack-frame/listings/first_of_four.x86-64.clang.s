# Clang 23.1.8, x86-64
# clang -std=c17 -O2 -S -masm=intel c/frame.c
first_of_four:
        sub     rsp, 24
        mov     rdi, rsp
        mov     esi, 4
        call    fill@PLT
        mov     eax, dword ptr [rsp]
        add     rsp, 24
        ret
