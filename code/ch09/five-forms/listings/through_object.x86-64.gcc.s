# GCC 16.2.0, x86-64
# g++ -std=c++20 -O2 -S -masm=intel cpp/forms.cc
through_object:
        mov     eax, edi
        imul    eax, esi
        ret
