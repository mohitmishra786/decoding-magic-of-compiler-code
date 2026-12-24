# Clang 23.1.8, x86-64
# clang -std=c17 -O2 -S -masm=intel c/helper.c
weigh_unknown:
        push    rbp
        push    r15
        push    r14
        push    r13
        push    r12
        push    rbx
        push    rax
        test    esi, esi
        jle     .LBB3_1
        mov     ebx, edx
        mov     r14, rdi
        mov     r12d, esi
        xor     r15d, r15d
        xor     r13d, r13d
.LBB3_4:
        mov     ebp, dword ptr [r14 + 4*r13]
        mov     edi, ebx
        call    weight_unknown@PLT
        imul    eax, ebp
        add     r15d, eax
        inc     r13
        cmp     r12, r13
        jne     .LBB3_4
        jmp     .LBB3_2
.LBB3_1:
        xor     r15d, r15d
.LBB3_2:
        mov     eax, r15d
        add     rsp, 8
        pop     rbx
        pop     r12
        pop     r13
        pop     r14
        pop     r15
        pop     rbp
        ret
