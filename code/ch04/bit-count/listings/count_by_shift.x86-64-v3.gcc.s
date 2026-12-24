# GCC 16.2.0, x86-64-v3
# gcc -std=c17 -O2 -march=x86-64-v3 -S -masm=intel c/bits.c
count_by_shift:
        xor     eax, eax
        test    edi, edi
        je      .L4
.L3:
        mov     edx, edi
        and     edx, 1
        add     eax, edx
        shr     edi
        jne     .L3
        ret
.L4:
        ret
