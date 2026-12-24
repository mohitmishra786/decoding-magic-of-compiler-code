# GCC 16.2.0, x86-64
# g++ -std=c++20 -O2 -S -masm=intel cpp/work.cc
sum_kept_cpp:
        test    esi, esi
        jle     .L4
        mov     esi, esi
        xor     eax, eax
        lea     rdx, [rdi+rsi*4]
.L3:
        add     eax, DWORD PTR [rdi]
        add     rdi, 4
        cmp     rdi, rdx
        jne     .L3
        ret
.L4:
        xor     eax, eax
        ret
