# Clang 23.1.8, x86-64
# clang -std=c17 -O2 -S -masm=intel c/gather.c
sum_picked:
        test    edx, edx
        jle     .LBB0_1
        mov     r8d, edx
        mov     ecx, r8d
        and     ecx, 3
        cmp     edx, 4
        jae     .LBB0_8
        xor     edx, edx
        xor     eax, eax
        jmp     .LBB0_5
.LBB0_1:
        xor     eax, eax
        ret
.LBB0_8:
        and     r8d, 2147483644
        xor     edx, edx
        xor     eax, eax
.LBB0_9:
        mov     r9d, dword ptr [rsi + 4*rdx]
        mov     r10d, dword ptr [rsi + 4*rdx + 4]
        add     eax, dword ptr [rdi + 4*r9]
        add     eax, dword ptr [rdi + 4*r10]
        mov     r9d, dword ptr [rsi + 4*rdx + 8]
        add     eax, dword ptr [rdi + 4*r9]
        mov     r9d, dword ptr [rsi + 4*rdx + 12]
        add     eax, dword ptr [rdi + 4*r9]
        add     rdx, 4
        cmp     r8, rdx
        jne     .LBB0_9
        test    rcx, rcx
        je      .LBB0_7
.LBB0_5:
        lea     rdx, [rsi + 4*rdx]
        xor     esi, esi
.LBB0_6:
        mov     r8d, dword ptr [rdx + 4*rsi]
        add     eax, dword ptr [rdi + 4*r8]
        inc     rsi
        cmp     rcx, rsi
        jne     .LBB0_6
.LBB0_7:
        ret
