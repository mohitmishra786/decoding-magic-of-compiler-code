# GCC 16.2.0, x86-64
# gcc -std=c17 -O2 -S -masm=intel c/counters.c
count_together:
        test    rsi, rsi
        jle     .L1
        xor     eax, eax
        test    sil, 1
        je      .L3
        lock    add	QWORD PTR [rdi], 1
        mov     eax, 1
        cmp     rsi, 1
        je      .L11
.L3:
        lock    add	QWORD PTR [rdi], 1
        lock    add	QWORD PTR [rdi], 1
        add     rax, 2
        cmp     rsi, rax
        jne     .L3
.L1:
        ret
.L11:
        ret
