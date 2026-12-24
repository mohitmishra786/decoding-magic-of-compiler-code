# GCC 16.2.0, x86-64
# gcc -std=c17 -O2 -S -masm=intel c/attributes.c
twice:
        push    rbx
        sub     rsp, 16
        mov     DWORD PTR [rsp+12], edi
        call    look_up
        mov     edi, DWORD PTR [rsp+12]
        mov     ebx, eax
        call    look_up
        add     rsp, 16
        add     eax, ebx
        pop     rbx
        ret
