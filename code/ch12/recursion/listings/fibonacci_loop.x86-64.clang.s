# Clang 23.1.8, x86-64
# clang -std=c17 -O2 -S -masm=intel c/recursion.c
fibonacci_loop:
        test    edi, edi
        je      .LBB3_1
        mov     ecx, edi
        and     ecx, 7
        cmp     edi, 8
        jae     .LBB3_4
        xor     eax, eax
        mov     edx, 1
        jmp     .LBB3_7
.LBB3_1:
        xor     eax, eax
        ret
.LBB3_4:
        and     edi, -8
        xor     eax, eax
        mov     edx, 1
.LBB3_5:
        add     eax, edx
        add     edx, eax
        add     eax, edx
        add     edx, eax
        add     eax, edx
        add     edx, eax
        add     eax, edx
        add     edx, eax
        add     edi, -8
        jne     .LBB3_5
        test    ecx, ecx
        je      .LBB3_9
.LBB3_7:
        mov     esi, eax
.LBB3_8:
        mov     eax, edx
        add     esi, edx
        mov     edx, esi
        mov     esi, eax
        dec     ecx
        jne     .LBB3_8
.LBB3_9:
        ret
