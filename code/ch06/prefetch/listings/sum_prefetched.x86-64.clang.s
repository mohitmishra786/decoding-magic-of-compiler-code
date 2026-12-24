# Clang 23.1.8, x86-64
# clang -std=c17 -O2 -S -masm=intel c/gather.c
sum_prefetched:
        test    edx, edx
        jle     .LBB1_1
        mov     ecx, edx
        cmp     edx, 1
        jne     .LBB1_9
        xor     edx, edx
        xor     eax, eax
        jmp     .LBB1_5
.LBB1_1:
        xor     eax, eax
        ret
.LBB1_9:
        mov     r8d, ecx
        and     r8d, 2147483646
        xor     edx, edx
        xor     eax, eax
        jmp     .LBB1_10
.LBB1_14:
        mov     r9d, dword ptr [rsi + 4*rdx]
        add     eax, dword ptr [rdi + 4*r9]
        mov     r9d, dword ptr [rsi + 4*rdx + 4]
        add     eax, dword ptr [rdi + 4*r9]
        add     rdx, 2
        cmp     r8, rdx
        je      .LBB1_4
.LBB1_10:
        lea     r9, [rdx + 32]
        cmp     r9, rcx
        jae     .LBB1_12
        mov     r9d, dword ptr [rsi + 4*rdx + 128]
        prefetcht0 byte ptr [rdi + 4*r9]
.LBB1_12:
        lea     r9, [rdx + 33]
        cmp     r9, rcx
        jae     .LBB1_14
        mov     r9d, dword ptr [rsi + 4*rdx + 132]
        prefetcht0 byte ptr [rdi + 4*r9]
        jmp     .LBB1_14
.LBB1_4:
        test    cl, 1
        je      .LBB1_8
.LBB1_5:
        lea     r8, [rdx + 32]
        cmp     r8, rcx
        jae     .LBB1_7
        mov     ecx, dword ptr [rsi + 4*rdx + 128]
        prefetcht0 byte ptr [rdi + 4*rcx]
.LBB1_7:
        mov     ecx, dword ptr [rsi + 4*rdx]
        add     eax, dword ptr [rdi + 4*rcx]
.LBB1_8:
        ret
