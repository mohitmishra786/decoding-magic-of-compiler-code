# Clang 23.1.8, x86-64
# clang -std=c17 -O2 -S -masm=intel c/unroll.c
translate:
        test    rdx, rdx
        je      .LBB0_6
        mov     eax, edx
        and     eax, 3
        cmp     rdx, 4
        jae     .LBB0_7
        xor     r8d, r8d
        jmp     .LBB0_4
.LBB0_7:
        and     rdx, -4
        xor     r8d, r8d
.LBB0_8:
        movzx   r9d, byte ptr [rsi + r8]
        movzx   r9d, byte ptr [rcx + r9]
        mov     byte ptr [rdi + r8], r9b
        movzx   r9d, byte ptr [rsi + r8 + 1]
        movzx   r9d, byte ptr [rcx + r9]
        mov     byte ptr [rdi + r8 + 1], r9b
        movzx   r9d, byte ptr [rsi + r8 + 2]
        movzx   r9d, byte ptr [rcx + r9]
        mov     byte ptr [rdi + r8 + 2], r9b
        movzx   r9d, byte ptr [rsi + r8 + 3]
        movzx   r9d, byte ptr [rcx + r9]
        mov     byte ptr [rdi + r8 + 3], r9b
        add     r8, 4
        cmp     rdx, r8
        jne     .LBB0_8
        test    rax, rax
        je      .LBB0_6
.LBB0_4:
        add     rdi, r8
        add     rsi, r8
        xor     edx, edx
.LBB0_5:
        movzx   r8d, byte ptr [rsi + rdx]
        movzx   r8d, byte ptr [rcx + r8]
        mov     byte ptr [rdi + rdx], r8b
        inc     rdx
        cmp     rax, rdx
        jne     .LBB0_5
.LBB0_6:
        ret
