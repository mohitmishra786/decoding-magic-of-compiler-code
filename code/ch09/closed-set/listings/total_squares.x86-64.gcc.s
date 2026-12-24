# GCC 16.2.0, x86-64
# g++ -std=c++20 -O2 -S -masm=intel cpp/closed.cc
total_squares:
        test    esi, esi
        jle     .L15
        mov     esi, esi
        xor     edx, edx
        lea     rcx, [rdi+rsi*4]
.L14:
        mov     eax, DWORD PTR [rdi]
        add     rdi, 4
        imul    eax, eax
        add     edx, eax
        cmp     rdi, rcx
        jne     .L14
        mov     eax, edx
        ret
.L15:
        xor     edx, edx
        mov     eax, edx
        ret
