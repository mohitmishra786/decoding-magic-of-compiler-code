# Clang 23.1.8, x86-64-v3
# clang -std=c17 -O3 -march=x86-64-v3 -S -masm=intel c/search.c
linear_exit:
        mov     eax, esi
        test    esi, esi
        jle     .LBB0_4
        xor     ecx, ecx
.LBB0_2:
        cmp     dword ptr [rdi + 4*rcx], edx
        jge     .LBB0_5
        inc     rcx
        cmp     rax, rcx
        jne     .LBB0_2
.LBB0_4:
        ret
.LBB0_5:
        mov     eax, ecx
        ret
