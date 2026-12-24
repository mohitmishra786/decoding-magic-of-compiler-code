# GCC 16.2.0, x86-64
# gcc -std=c17 -O2 -S -masm=intel c/attributes.c
twice_pure:
        sub     rsp, 8
        call    look_up_pure
        add     rsp, 8
        add     eax, eax
        ret
