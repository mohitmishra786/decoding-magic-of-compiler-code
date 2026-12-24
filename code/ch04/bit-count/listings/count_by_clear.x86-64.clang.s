# Clang 23.1.8, x86-64
# clang -std=c17 -O2 -S -masm=intel c/bits.c
count_by_clear:
        xor     eax, eax
        test    edi, edi
        je      .LBB1_2
.LBB1_1:
        lea     ecx, [rdi - 1]
        inc     eax
        and     ecx, edi
        mov     edi, ecx
        jne     .LBB1_1
.LBB1_2:
        ret
