# Clang 23.1.8, x86-64-v3
# clang -std=c17 -O3 -march=x86-64-v3 -S -masm=intel c/search.c
binary_branch:
        xor     eax, eax
        test    esi, esi
        jg      .LBB2_1
        jmp     .LBB2_5
.LBB2_3:
        mov     esi, r8d
        cmp     eax, esi
        jge     .LBB2_5
.LBB2_1:
        mov     ecx, esi
        sub     ecx, eax
        shr     ecx
        lea     r8d, [rcx + rax]
        cmp     dword ptr [rdi + 4*r8], edx
        jge     .LBB2_3
        add     eax, ecx
        inc     eax
        cmp     eax, esi
        jl      .LBB2_1
.LBB2_5:
        ret
