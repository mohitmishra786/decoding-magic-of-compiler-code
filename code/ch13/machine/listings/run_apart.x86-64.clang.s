# Clang 23.1.8, x86-64
# clang -std=c17 -O2 -S -masm=intel c/machine.c
run:
        push    rbp
        push    r14
        push    rbx
        sub     rsp, 64
        mov     rbx, rdi
        xorps   xmm0, xmm0
        movaps  xmmword ptr [rsp], xmm0
        movaps  xmmword ptr [rsp + 48], xmm0
        movaps  xmmword ptr [rsp + 32], xmm0
        movaps  xmmword ptr [rsp + 16], xmm0
        mov     qword ptr [rsp], rsi
        xor     ecx, ecx
        lea     r14, [rip + .LJTI0_0]
        jmp     .LBB0_3
.LBB0_1:
        mov     rcx, qword ptr [rsp + 8*rsi]
        sar     rcx
.LBB0_2:
        mov     qword ptr [rsp + 8*rax], rcx
        mov     ecx, ebp
.LBB0_3:
        movsxd  rcx, ecx
        movzx   edx, byte ptr [rbx + 8*rcx]
        cmp     rdx, 8
        ja      .LBB0_12
        lea     ebp, [rcx + 1]
        movzx   eax, byte ptr [rbx + 8*rcx + 1]
        movzx   esi, byte ptr [rbx + 8*rcx + 2]
        movzx   r8d, byte ptr [rbx + 8*rcx + 3]
        mov     ecx, dword ptr [rbx + 8*rcx + 4]
        movsxd  rdx, dword ptr [r14 + 4*rdx]
        add     rdx, r14
        jmp     rdx
.LBB0_5:
        movsxd  rcx, ecx
        jmp     .LBB0_2
.LBB0_6:
        mov     rdi, qword ptr [rsp + 8*rsi]
        lea     rsi, [rsp + 8*rax]
        call    checked_triple@PLT
        mov     ecx, ebp
        test    al, al
        jne     .LBB0_3
        jmp     .LBB0_14
.LBB0_7:
        mov     rcx, qword ptr [rsp + 8*rsi]
        and     ecx, 1
        jmp     .LBB0_2
.LBB0_8:
        mov     rdi, qword ptr [rsp + 8*rsi]
        mov     rsi, qword ptr [rsp + 8*r8]
        lea     rdx, [rsp + 8*rax]
        call    checked_add@PLT
        mov     ecx, ebp
        test    al, al
        jne     .LBB0_3
        jmp     .LBB0_14
.LBB0_9:
        mov     rcx, qword ptr [rsp + 8*rsi]
        xor     edx, edx
        cmp     rcx, qword ptr [rsp + 8*r8]
        setl    dl
        mov     qword ptr [rsp + 8*rax], rdx
        mov     ecx, ebp
        jmp     .LBB0_3
.LBB0_10:
        cmp     qword ptr [rsp + 8*rax], 0
        cmove   ecx, ebp
        jmp     .LBB0_3
.LBB0_14:
        mov     rax, -1
        jmp     .LBB0_15
.LBB0_11:
        mov     rax, qword ptr [rsp + 8*rax]
        jmp     .LBB0_15
.LBB0_12:
        mov     rax, -2
.LBB0_15:
        add     rsp, 64
        pop     rbx
        pop     r14
        pop     rbp
        ret
.LJTI0_0:
        .long   .LBB0_5-.LJTI0_0
        .long   .LBB0_8-.LJTI0_0
        .long   .LBB0_6-.LJTI0_0
        .long   .LBB0_7-.LJTI0_0
        .long   .LBB0_1-.LJTI0_0
        .long   .LBB0_9-.LJTI0_0
        .long   .LBB0_10-.LJTI0_0
        .long   .LBB0_3-.LJTI0_0
        .long   .LBB0_11-.LJTI0_0
