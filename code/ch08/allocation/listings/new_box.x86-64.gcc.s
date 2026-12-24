# GCC 16.2.0, x86-64
# gcc -std=c17 -O2 -S -masm=intel c/box.c
new_box:
        push    rbx
        mov     ebx, edi
        mov     edi, 4
        call    malloc
        test    rax, rax
        je      .L3
        add     ebx, 1
        mov     DWORD PTR [rax], ebx
.L3:
        pop     rbx
        ret
