# Clang 23.1.8, x86-64
# clang++ -std=c++20 -O2 -S -masm=intel cpp/forms.cc
through_final:
        mov     eax, dword ptr [rdi + 12]
        imul    eax, dword ptr [rdi + 8]
        ret
