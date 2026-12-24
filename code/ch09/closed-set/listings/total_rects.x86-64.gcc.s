# GCC 16.2.0, x86-64
# g++ -std=c++20 -O2 -S -masm=intel cpp/closed.cc
total_rects:
        test    esi, esi
        jle     .L10
        mov     esi, esi
        xor     edx, edx
        lea     rcx, [rdi+rsi*8]
.L9:
        mov     eax, DWORD PTR [rdi]
        imul    eax, DWORD PTR [rdi+4]
        add     rdi, 8
        add     edx, eax
        cmp     rcx, rdi
        jne     .L9
        mov     eax, edx
        ret
.L10:
        xor     edx, edx
        mov     eax, edx
        ret
