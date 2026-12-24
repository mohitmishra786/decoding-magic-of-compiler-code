# Clang 23.1.8, x86-64
# clang -std=c17 -O2 -S -masm=intel c/checked.c
checked_add:
        add     rdi, rsi
        mov     qword ptr [rdx], rdi
        setno   al
        ret
