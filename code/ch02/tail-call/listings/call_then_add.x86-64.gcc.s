# GCC 16.2.0, x86-64
# gcc -std=c17 -O2 -S -masm=intel c/tail.c
call_then_add:
        sub     rsp, 8
        add     edi, 1
        call    step
        add     rsp, 8
        add     eax, 1
        ret
