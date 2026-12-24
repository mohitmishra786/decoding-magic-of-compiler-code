# GCC 16.2.0, x86-64
# gcc -std=c17 -O2 -S -masm=intel c/idioms.c
length:
        cmp     BYTE PTR [rdi], 0
        je      .L25
        sub     rsp, 8
        add     rdi, 1
        call    strlen
        add     rsp, 8
        add     rax, 1
        ret
.L25:
        xor     eax, eax
        ret
