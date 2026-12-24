# Clang 23.1.8, x86-64
# clang -std=c17 -O2 -fno-vectorize -fno-unroll-loops -S -masm=intel \
#   c/invariant.c
with_product:
        test    rsi, rsi
        je      .LBB0_1
        imul    ecx, edx
        xor     edx, edx
        xor     r8d, r8d
        xor     eax, eax
.LBB0_4:
        mov     r9d, dword ptr [rdi + 4*r8]
        mov     r10d, r9d
        xor     r10d, ecx
        test    r9d, r9d
        cmovle  r10d, edx
        add     eax, r10d
        inc     r8
        cmp     rsi, r8
        jne     .LBB0_4
        ret
.LBB0_1:
        xor     eax, eax
        ret
