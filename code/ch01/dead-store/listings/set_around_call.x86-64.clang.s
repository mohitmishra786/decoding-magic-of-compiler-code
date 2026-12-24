# Clang 23.1.8, x86-64
# clang -std=c17 -O2 -S -masm=intel c/dead.c
set_around_call:
        push    rbx
        mov     rbx, rdi
        mov     dword ptr [rdi], 1
        call    report@PLT
        mov     dword ptr [rbx], 2
        pop     rbx
        ret
