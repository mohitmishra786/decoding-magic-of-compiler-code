# Clang 23.1.8, x86-64-v3
# clang -std=c17 -O2 -march=x86-64-v3 -S -masm=intel c/bits.c
count_by_shift:
        xor     eax, eax
        test    edi, edi
        je      .LBB0_2
.LBB0_1:
        mov     ecx, edi
        and     ecx, 1
        add     eax, ecx
        shr     edi
        jne     .LBB0_1
.LBB0_2:
        ret
