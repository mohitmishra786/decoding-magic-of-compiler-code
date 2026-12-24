# Clang 23.1.8, x86-64
# clang -std=c17 -O2 -S -masm=intel c/keep.c
keep_always:
        test    rdx, rdx
        je      .LBB1_1
        cmp     rdx, 1
        jne     .LBB1_7
        xor     ecx, ecx
        xor     eax, eax
        jmp     .LBB1_5
.LBB1_1:
        xor     eax, eax
        ret
.LBB1_7:
        mov     r8, rdx
        and     r8, -2
        xor     ecx, ecx
        xor     eax, eax
.LBB1_8:
        mov     r9d, dword ptr [rsi + 4*rcx]
        mov     dword ptr [rdi + 4*rax], r9d
        xor     r10d, r10d
        test    r9d, r9d
        setg    r10b
        add     r10, rax
        mov     r9d, dword ptr [rsi + 4*rcx + 4]
        mov     dword ptr [rdi + 4*r10], r9d
        xor     eax, eax
        test    r9d, r9d
        setg    al
        add     rax, r10
        add     rcx, 2
        cmp     r8, rcx
        jne     .LBB1_8
        test    dl, 1
        je      .LBB1_6
.LBB1_5:
        mov     rdx, rax
        mov     ecx, dword ptr [rsi + 4*rcx]
        mov     dword ptr [rdi + 4*rax], ecx
        xor     eax, eax
        test    ecx, ecx
        setg    al
        add     rax, rdx
.LBB1_6:
        ret
