# GCC 16.2.0, x86-64
# gcc -std=c17 -O2 -S -masm=intel c/unroll.c
hash:
        test    rsi, rsi
        je      .L38
        add     rsi, rdi
        xor     eax, eax
.L37:
        mov     edx, eax
        add     rdi, 1
        sal     edx, 5
        sub     edx, eax
        movzx   eax, BYTE PTR [rdi-1]
        add     eax, edx
        cmp     rdi, rsi
        jne     .L37
        ret
.L38:
        xor     eax, eax
        ret
