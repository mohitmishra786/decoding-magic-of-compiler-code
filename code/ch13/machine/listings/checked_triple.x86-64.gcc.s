# GCC 16.2.0, x86-64
# gcc -std=c17 -O2 -S -masm=intel c/checked.c
checked_triple:
        xor     eax, eax
        imul    rdi, rdi, 3
        jo      .L8
        add     rdi, 1
        setno   al
.L8:
        mov     QWORD PTR [rsi], rdi
        ret
