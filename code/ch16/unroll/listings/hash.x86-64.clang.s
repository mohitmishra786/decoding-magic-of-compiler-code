# Clang 23.1.8, x86-64
# clang -std=c17 -O2 -S -masm=intel c/unroll.c
hash:
        test    rsi, rsi
        je      .LBB3_1
        mov     ecx, esi
        and     ecx, 3
        cmp     rsi, 4
        jae     .LBB3_8
        xor     edx, edx
        xor     eax, eax
        jmp     .LBB3_5
.LBB3_1:
        xor     eax, eax
        ret
.LBB3_8:
        and     rsi, -4
        xor     edx, edx
        xor     eax, eax
.LBB3_9:
        mov     r8d, eax
        shl     r8d, 5
        sub     r8d, eax
        movzx   eax, byte ptr [rdi + rdx]
        add     eax, r8d
        mov     r8d, eax
        shl     r8d, 5
        sub     r8d, eax
        movzx   eax, byte ptr [rdi + rdx + 1]
        add     eax, r8d
        mov     r8d, eax
        shl     r8d, 5
        sub     r8d, eax
        movzx   eax, byte ptr [rdi + rdx + 2]
        add     eax, r8d
        mov     r8d, eax
        shl     r8d, 5
        sub     r8d, eax
        movzx   eax, byte ptr [rdi + rdx + 3]
        add     eax, r8d
        add     rdx, 4
        cmp     rsi, rdx
        jne     .LBB3_9
        test    rcx, rcx
        je      .LBB3_7
.LBB3_5:
        add     rdi, rdx
        xor     edx, edx
.LBB3_6:
        mov     esi, eax
        shl     esi, 5
        sub     esi, eax
        movzx   eax, byte ptr [rdi + rdx]
        add     eax, esi
        inc     rdx
        cmp     rcx, rdx
        jne     .LBB3_6
.LBB3_7:
        ret
