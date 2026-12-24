# Clang 23.1.8, x86-64
# clang -std=c17 -O2 -fno-vectorize -fno-unroll-loops -S -masm=intel \
#   c/invariant.c
with_quotient:
        test    rsi, rsi
        je      .LBB1_1
        mov     r8d, edx
        xor     r9d, r9d
        xor     r10d, r10d
        jmp     .LBB1_4
.LBB1_6:
        inc     r10
        cmp     rsi, r10
        je      .LBB1_2
.LBB1_4:
        mov     r11d, dword ptr [rdi + 4*r10]
        test    r11d, r11d
        jle     .LBB1_6
        mov     eax, r8d
        cdq
        idiv    ecx
        xor     eax, r11d
        add     r9d, eax
        jmp     .LBB1_6
.LBB1_1:
        xor     r9d, r9d
.LBB1_2:
        mov     eax, r9d
        ret
