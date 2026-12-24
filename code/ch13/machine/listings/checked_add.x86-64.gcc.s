# GCC 16.2.0, x86-64
# gcc -std=c17 -O2 -S -masm=intel c/checked.c
checked_add:
        add     rdi, rsi
        mov     QWORD PTR [rdx], rdi
        setno   al
        ret
