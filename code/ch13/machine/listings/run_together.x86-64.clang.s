# Clang 23.1.8, x86-64
# clang -std=c17 -O2 -S -masm=intel whole/together.c
run:
        xorps   xmm0, xmm0
        movaps  xmmword ptr [rsp - 72], xmm0
        movaps  xmmword ptr [rsp - 24], xmm0
        movaps  xmmword ptr [rsp - 40], xmm0
        movaps  xmmword ptr [rsp - 56], xmm0
        mov     qword ptr [rsp - 72], rsi
        xor     r8d, r8d
        lea     rcx, [rip + .LJTI2_0]
        jmp     .LBB2_1
.LBB2_11:
        mov     rax, qword ptr [rsp + 8*r9 - 72]
        sar     rax
.LBB2_5:
        mov     qword ptr [rsp + 8*rsi - 72], rax
        mov     r8d, edx
.LBB2_1:
        movsxd  r8, r8d
        movzx   eax, byte ptr [rdi + 8*r8]
        cmp     rax, 8
        ja      .LBB2_2
        lea     edx, [r8 + 1]
        movzx   esi, byte ptr [rdi + 8*r8 + 1]
        movzx   r9d, byte ptr [rdi + 8*r8 + 2]
        movzx   r10d, byte ptr [rdi + 8*r8 + 3]
        mov     r8d, dword ptr [rdi + 8*r8 + 4]
        movsxd  rax, dword ptr [rcx + 4*rax]
        add     rax, rcx
        jmp     rax
.LBB2_4:
        movsxd  rax, r8d
        jmp     .LBB2_5
.LBB2_8:
        imul    r8, qword ptr [rsp + 8*r9 - 72], 3
        mov     rax, -1
        jo      .LBB2_15
        inc     r8
        mov     qword ptr [rsp + 8*rsi - 72], r8
        mov     r8d, edx
        jno     .LBB2_1
        jmp     .LBB2_15
.LBB2_10:
        mov     rax, qword ptr [rsp + 8*r9 - 72]
        and     eax, 1
        jmp     .LBB2_5
.LBB2_6:
        mov     rax, qword ptr [rsp + 8*r9 - 72]
        add     rax, qword ptr [rsp + 8*r10 - 72]
        mov     qword ptr [rsp + 8*rsi - 72], rax
        mov     r8d, edx
        jno     .LBB2_1
        jmp     .LBB2_7
.LBB2_12:
        mov     rax, qword ptr [rsp + 8*r9 - 72]
        xor     r8d, r8d
        cmp     rax, qword ptr [rsp + 8*r10 - 72]
        setl    r8b
        mov     qword ptr [rsp + 8*rsi - 72], r8
        mov     r8d, edx
        jmp     .LBB2_1
.LBB2_13:
        cmp     qword ptr [rsp + 8*rsi - 72], 0
        cmove   r8d, edx
        jmp     .LBB2_1
.LBB2_14:
        mov     rax, qword ptr [rsp + 8*rsi - 72]
.LBB2_15:
        ret
.LBB2_2:
        mov     rax, -2
        ret
.LBB2_7:
        mov     rax, -1
        ret
.LJTI2_0:
        .long   .LBB2_4-.LJTI2_0
        .long   .LBB2_6-.LJTI2_0
        .long   .LBB2_8-.LJTI2_0
        .long   .LBB2_10-.LJTI2_0
        .long   .LBB2_11-.LJTI2_0
        .long   .LBB2_12-.LJTI2_0
        .long   .LBB2_13-.LJTI2_0
        .long   .LBB2_1-.LJTI2_0
        .long   .LBB2_14-.LJTI2_0
