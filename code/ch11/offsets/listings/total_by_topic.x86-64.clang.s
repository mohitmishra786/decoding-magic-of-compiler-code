# Clang 23.1.8, x86-64
# clang -std=c17 -O2 -S -masm=intel c/order.c
total_by_topic:
        test    esi, esi
        jle     .LBB0_1
        mov     ecx, esi
        mov     eax, ecx
        and     eax, 3
        cmp     esi, 4
        jae     .LBB0_8
        xorpd   xmm0, xmm0
        xor     edx, edx
        jmp     .LBB0_5
.LBB0_1:
        xorps   xmm0, xmm0
        ret
.LBB0_8:
        and     ecx, 2147483644
        lea     rsi, [rdi + 8]
        xorpd   xmm0, xmm0
        xor     edx, edx
.LBB0_9:
        addsd   xmm0, qword ptr [rsi]
        addsd   xmm0, qword ptr [rsi + 24]
        addsd   xmm0, qword ptr [rsi + 48]
        addsd   xmm0, qword ptr [rsi + 72]
        add     rdx, 4
        add     rsi, 96
        cmp     rcx, rdx
        jne     .LBB0_9
        test    rax, rax
        je      .LBB0_7
.LBB0_5:
        lea     rcx, [rdx + 2*rdx]
        lea     rcx, [rdi + 8*rcx]
        add     rcx, 8
        shl     eax, 3
        lea     rax, [rax + 2*rax]
        xor     edx, edx
.LBB0_6:
        addsd   xmm0, qword ptr [rcx + rdx]
        add     rdx, 24
        cmp     rax, rdx
        jne     .LBB0_6
.LBB0_7:
        ret
