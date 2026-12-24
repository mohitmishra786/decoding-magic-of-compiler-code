# Clang 23.1.8, x86-64
# clang -std=c17 -O2 -S -masm=intel c/total.c
total_digits:
        xor     eax, eax
        cmp     rdi, rsi
        jae     .LBB2_10
.LBB2_2:
        cmp     byte ptr [rdi], 44
        lea     rdi, [rdi + 1]
        jne     .LBB2_2
.LBB2_3:
        cmp     byte ptr [rdi], 44
        lea     rdi, [rdi + 1]
        jne     .LBB2_3
        movzx   edx, byte ptr [rdi]
        lea     ecx, [rdx - 48]
        cmp     cl, 9
        ja      .LBB2_5
        xor     ecx, ecx
.LBB2_7:
        lea     rcx, [rcx + 4*rcx]
        add     dl, -48
        movzx   edx, dl
        lea     rcx, [rdx + 2*rcx]
        movzx   edx, byte ptr [rdi + 1]
        inc     rdi
        lea     r8d, [rdx - 48]
        cmp     r8b, 10
        jb      .LBB2_7
        jmp     .LBB2_8
.LBB2_5:
        xor     ecx, ecx
.LBB2_8:
        cmp     byte ptr [rdi], 10
        lea     rdi, [rdi + 1]
        jne     .LBB2_8
        add     rax, rcx
        cmp     rdi, rsi
        jb      .LBB2_2
.LBB2_10:
        ret
