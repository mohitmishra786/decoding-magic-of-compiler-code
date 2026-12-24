# Clang 23.1.8, x86-64-v3
# clang -std=c17 -O3 -march=x86-64-v3 -S -masm=intel c/search.c
binary_steps:
        test    esi, esi
        jle     .LBB3_1
        mov     rcx, rdi
        cmp     esi, 1
        je      .LBB3_5
        mov     rcx, rdi
.LBB3_4:
        mov     eax, esi
        shr     eax
        cmp     dword ptr [rcx + 4*rax - 4], edx
        mov     r8d, 0
        cmovl   r8d, eax
        lea     rcx, [rcx + 4*r8]
        sub     esi, eax
        cmp     esi, 1
        jg      .LBB3_4
.LBB3_5:
        mov     rsi, rcx
        sub     rsi, rdi
        shr     rsi, 2
        xor     eax, eax
        cmp     dword ptr [rcx], edx
        setl    al
        add     eax, esi
        ret
.LBB3_1:
        xor     eax, eax
        ret
