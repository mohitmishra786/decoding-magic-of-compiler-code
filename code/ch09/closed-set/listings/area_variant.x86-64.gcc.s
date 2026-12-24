# GCC 16.2.0, x86-64
# g++ -std=c++20 -O2 -S -masm=intel cpp/closed.cc
area_variant:
        movzx   eax, BYTE PTR [rdi+8]
        cmp     rax, 1
        je      .L2
        cmp     rax, 2
        mov     eax, DWORD PTR [rdi]
        jne     .L6
        ret
.L6:
        imul    eax, DWORD PTR [rdi+4]
        ret
.L2:
        mov     eax, DWORD PTR [rdi]
        imul    eax, eax
        ret
