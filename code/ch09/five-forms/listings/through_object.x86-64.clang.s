# Clang 23.1.8, x86-64
# clang++ -std=c++20 -O2 -S -masm=intel cpp/forms.cc
through_object:
        mov     eax, edi
        imul    eax, esi
        ret
