# GCC 16.2.0, x86-64
# gcc -std=c17 -O2 -S -masm=intel c/bits.c
count_builtin:
        sub     rsp, 8
        mov     edi, edi
        call    __popcountdi2
        add     rsp, 8
        ret
