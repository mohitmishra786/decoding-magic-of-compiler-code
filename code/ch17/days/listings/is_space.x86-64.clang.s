# Clang 23.1.8, x86-64
# clang -std=c17 -O2 -S -masm=intel c/days.c
is_space:
        lea     ecx, [rdi - 9]
        cmp     ecx, 24
        setb    al
        mov     edx, 8388623
        shr     edx, cl
        and     dl, al
        cmp     edi, 13
        sete    al
        or      al, dl
        movzx   eax, al
        ret
