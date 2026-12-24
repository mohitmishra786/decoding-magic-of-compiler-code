# Clang 23.1.8, x86-64
# clang -std=c17 -O2 -S -masm=intel c/formula.c
multiples:
        test    edi, edi
        je      .LBB1_1
        xor     r8d, r8d
        mov     ecx, 0
        cmp     edi, 1
        je      .LBB1_6
        mov     r9d, edi
        and     r9d, -2
        xor     r8d, r8d
        xor     ecx, ecx
.LBB1_4:
        mov     eax, r8d
        xor     edx, edx
        div     esi
        xor     r10d, r10d
        test    edx, edx
        sete    r10b
        lea     eax, [r8 + 1]
        xor     edx, edx
        div     esi
        cmp     edx, 1
        adc     ecx, r10d
        add     r8d, 2
        cmp     r9d, r8d
        jne     .LBB1_4
        test    dil, 1
        je      .LBB1_7
.LBB1_6:
        mov     eax, r8d
        xor     edx, edx
        div     esi
        cmp     edx, 1
        adc     ecx, 0
.LBB1_7:
        mov     eax, ecx
        ret
.LBB1_1:
        xor     eax, eax
        ret
