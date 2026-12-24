# GCC 16.2.0, x86-64
# gcc -std=c17 -O2 -S -masm=intel c/length.c
replace_once:
        sub     rsp, 24
        mov     QWORD PTR [rsp+8], rdi
        call    strlen
        test    rax, rax
        je      .L19
        mov     rdi, QWORD PTR [rsp+8]
        add     rax, rdi
.L22:
        cmp     BYTE PTR [rdi], 32
        jne     .L21
        mov     BYTE PTR [rdi], 95
.L21:
        add     rdi, 1
        cmp     rdi, rax
        jne     .L22
.L19:
        add     rsp, 24
        ret
