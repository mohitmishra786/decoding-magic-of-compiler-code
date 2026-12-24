# GCC 16.2.0, x86-64
# gcc -std=c17 -O2 -S -masm=intel c/bits.c
count_by_clear:
        xor     edx, edx
        test    edi, edi
        je      .L7
.L9:
        lea     eax, [rdi-1]
        add     edx, 1
        and     edi, eax
        jne     .L9
.L7:
        mov     eax, edx
        ret
