# Clang 23.1.8, x86-64
# clang++ -std=c++20 -O2 -S -masm=intel cpp/forms.cc
through_base:
        mov     rax, qword ptr [rdi]
        jmp     qword ptr [rax]
