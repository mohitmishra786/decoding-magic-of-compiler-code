# GCC 16.2.0, x86-64
# g++ -std=c++20 -O2 -S -masm=intel cpp/forms.cc
through_open:
        mov     rax, QWORD PTR [rdi]
        mov     rax, QWORD PTR [rax]
        cmp     rax, OFFSET FLAT:_ZNK4Rect4areaEv
        jne     .L19
        mov     eax, DWORD PTR [rdi+8]
        imul    eax, DWORD PTR [rdi+12]
        ret
.L19:
        jmp     rax
