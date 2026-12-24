# GCC 16.2.0, x86-64
# gcc -std=c17 -O2 -S -masm=intel c/days.c
is_space:
        lea     eax, [rdi-9]
        cmp     eax, 4
        setbe   al
        cmp     edi, 32
        sete    dl
        or      eax, edx
        movzx   eax, al
        ret
