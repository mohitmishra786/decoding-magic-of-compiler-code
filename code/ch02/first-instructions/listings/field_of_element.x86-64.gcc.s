# GCC 16.2.0, x86-64
# gcc -std=c17 -O2 -S -masm=intel c/ops.c
field_of_element:
        lea     rax, [rsi+rsi*2]
        mov     eax, DWORD PTR [rdi+8+rax*4]
        ret
