# Clang 23.1.8, x86-64
# clang++ -std=c++20 -O2 -S -masm=intel cpp/base.cc
size_message:
        mov     eax, 8
        ret
