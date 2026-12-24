# Clang 23.1.8, x86-64
# clang -std=c17 -O2 -S -masm=intel c/idioms.c
ones:
        test    rsi, rsi
        je      .LBB2_7
        cmp     rsi, 8
        jae     .LBB2_4
        xor     eax, eax
        jmp     .LBB2_3
.LBB2_4:
        mov     rax, rsi
        and     rax, -8
        xor     ecx, ecx
        movaps  xmm0, xmmword ptr [rip + .LCPI2_0]
.LBB2_5:
        movups  xmmword ptr [rdi + 4*rcx], xmm0
        movups  xmmword ptr [rdi + 4*rcx + 16], xmm0
        add     rcx, 8
        cmp     rax, rcx
        jne     .LBB2_5
        jmp     .LBB2_6
.LBB2_3:
        mov     dword ptr [rdi + 4*rax], 1
        inc     rax
.LBB2_6:
        cmp     rsi, rax
        jne     .LBB2_3
.LBB2_7:
        ret
.LCPI2_0:
        .long   1
        .long   1
        .long   1
        .long   1
