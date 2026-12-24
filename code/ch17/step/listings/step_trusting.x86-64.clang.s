# Clang 23.1.8, x86-64
# clang -std=c17 -O2 -S -masm=intel c/step.c
step_trusting:
        mov     eax, esi
        mov     ecx, edi
        lea     rdx, [rip + .LJTI1_0]
        movsxd  rcx, dword ptr [rdx + 4*rcx]
        add     rcx, rdx
        jmp     rcx
.LBB1_1:
        inc     eax
        ret
.LBB1_5:
        neg     eax
        ret
.LBB1_3:
        xor     eax, 85
        ret
.LBB1_4:
        movsxd  rcx, eax
        imul    rcx, rcx, -1840700269
        shr     rcx, 32
        add     ecx, eax
        mov     eax, ecx
        shr     eax, 31
        sar     ecx, 2
        add     ecx, eax
        mov     eax, ecx
        ret
.LBB1_2:
        lea     eax, [rax + 2*rax]
        ret
.LBB1_6:
        shl     eax, 2
        ret
.LJTI1_0:
        .long   .LBB1_1-.LJTI1_0
        .long   .LBB1_2-.LJTI1_0
        .long   .LBB1_3-.LJTI1_0
        .long   .LBB1_4-.LJTI1_0
        .long   .LBB1_5-.LJTI1_0
        .long   .LBB1_6-.LJTI1_0
