# Clang 23.1.8, x86-64
# clang -std=c17 -O2 -S -masm=intel c/shape.c
shape_area:
        mov     rax, qword ptr [rdi]
        jmp     qword ptr [rax]
