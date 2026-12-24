# Clang 23.1.8, x86-64
# clang -std=c17 -O2 -S -masm=intel c/order.c
total_by_size:
        test    esi, esi
        jle     .LBB1_1
        mov     edx, esi
        mov     eax, edx
        and     eax, 3
        cmp     esi, 4
        jae     .LBB1_8
        xorpd   xmm0, xmm0
        xor     ecx, ecx
        jmp     .LBB1_5
.LBB1_1:
        xorps   xmm0, xmm0
        ret
.LBB1_8:
        and     edx, 2147483644
        lea     rsi, [rdi + 48]
        xorpd   xmm0, xmm0
        xor     ecx, ecx
.LBB1_9:
        addsd   xmm0, qword ptr [rsi - 48]
        addsd   xmm0, qword ptr [rsi - 32]
        addsd   xmm0, qword ptr [rsi - 16]
        addsd   xmm0, qword ptr [rsi]
        add     rcx, 4
        add     rsi, 64
        cmp     rdx, rcx
        jne     .LBB1_9
        test    rax, rax
        je      .LBB1_7
.LBB1_5:
        shl     rcx, 4
        add     rdi, rcx
        shl     eax, 4
        xor     ecx, ecx
.LBB1_6:
        addsd   xmm0, qword ptr [rdi + rcx]
        add     rcx, 16
        cmp     rax, rcx
        jne     .LBB1_6
.LBB1_7:
        ret
