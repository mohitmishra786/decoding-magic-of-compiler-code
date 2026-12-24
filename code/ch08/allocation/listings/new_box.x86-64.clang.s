# Clang 23.1.8, x86-64
# clang -std=c17 -O2 -S -masm=intel c/box.c
new_box:
        push    rbx
        mov     ebx, edi
        mov     edi, 4
        call    malloc@PLT
        test    rax, rax
        je      .LBB1_2
        inc     ebx
        mov     dword ptr [rax], ebx
.LBB1_2:
        pop     rbx
        ret
