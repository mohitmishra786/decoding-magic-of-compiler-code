# Clang 23.1.8, x86-64
# clang -std=c17 -O2 -S -masm=intel c/attributes.c
checked_total:
        push    rbp
        push    r15
        push    r14
        push    rbx
        push    rax
        test    esi, esi
        jle     .LBB4_1
        mov     rbx, rdi
        mov     r15d, esi
        xor     r14d, r14d
        xor     ebp, ebp
        jmp     .LBB4_4
.LBB4_6:
        add     ebp, eax
        inc     r14
        cmp     r15, r14
        je      .LBB4_2
.LBB4_4:
        mov     eax, dword ptr [rbx + 4*r14]
        test    eax, eax
        jns     .LBB4_6
        mov     edi, r14d
        call    report@PLT
        mov     eax, dword ptr [rbx + 4*r14]
        jmp     .LBB4_6
.LBB4_1:
        xor     ebp, ebp
.LBB4_2:
        mov     eax, ebp
        add     rsp, 8
        pop     rbx
        pop     r14
        pop     r15
        pop     rbp
        ret
