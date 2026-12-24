# Clang 23.1.8, x86-64
# clang -std=c17 -O2 -S -masm=intel c/step.c
step:
        mov     eax, esi
        cmp     edi, 5
        ja      .LBB0_8
        mov     ecx, edi
        lea     rdx, [rip + .LJTI0_0]
        movsxd  rcx, dword ptr [rdx + 4*rcx]
        add     rcx, rdx
        jmp     rcx
.LBB0_2:
        inc     eax
        ret
.LBB0_6:
        neg     eax
        ret
.LBB0_4:
        xor     eax, 85
        ret
.LBB0_5:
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
.LBB0_3:
        lea     eax, [rax + 2*rax]
        ret
.LBB0_7:
        shl     eax, 2
.LBB0_8:
        ret
.LJTI0_0:
        .long   .LBB0_2-.LJTI0_0
        .long   .LBB0_3-.LJTI0_0
        .long   .LBB0_4-.LJTI0_0
        .long   .LBB0_5-.LJTI0_0
        .long   .LBB0_6-.LJTI0_0
        .long   .LBB0_7-.LJTI0_0
