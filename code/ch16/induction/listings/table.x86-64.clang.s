# Clang 23.1.8, x86-64
# clang -std=c17 -O2 -fno-vectorize -fno-unroll-loops -S -masm=intel \
#   c/induction.c
table:
        test    rsi, rsi
        je      .LBB0_3
        mov     eax, 5
        xor     ecx, ecx
.LBB0_2:
        mov     dword ptr [rdi + 4*rcx], eax
        inc     rcx
        add     eax, edx
        cmp     rsi, rcx
        jne     .LBB0_2
.LBB0_3:
        ret
