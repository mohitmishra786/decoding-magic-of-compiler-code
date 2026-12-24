# Clang 23.1.8, x86-64
# clang -std=c17 -O2 -S -masm=intel c/keep.c
keep_if:
        test    rdx, rdx
        je      .LBB0_1
        cmp     rdx, 1
        jne     .LBB0_8
        xor     ecx, ecx
        xor     eax, eax
        jmp     .LBB0_5
.LBB0_1:
        xor     eax, eax
        ret
.LBB0_8:
        mov     r8, rdx
        and     r8, -2
        xor     ecx, ecx
        xor     eax, eax
        jmp     .LBB0_9
.LBB0_13:
        add     rcx, 2
        cmp     r8, rcx
        je      .LBB0_4
.LBB0_9:
        mov     r9d, dword ptr [rsi + 4*rcx]
        test    r9d, r9d
        jle     .LBB0_11
        mov     dword ptr [rdi + 4*rax], r9d
        inc     rax
.LBB0_11:
        mov     r9d, dword ptr [rsi + 4*rcx + 4]
        test    r9d, r9d
        jle     .LBB0_13
        mov     dword ptr [rdi + 4*rax], r9d
        inc     rax
        jmp     .LBB0_13
.LBB0_4:
        test    dl, 1
        je      .LBB0_7
.LBB0_5:
        mov     ecx, dword ptr [rsi + 4*rcx]
        test    ecx, ecx
        jle     .LBB0_7
        mov     dword ptr [rdi + 4*rax], ecx
        inc     rax
.LBB0_7:
        ret
