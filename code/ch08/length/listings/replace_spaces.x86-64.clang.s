# Clang 23.1.8, x86-64
# clang -std=c17 -O2 -S -masm=intel c/length.c
replace_spaces:
        cmp     byte ptr [rdi], 0
        je      .LBB1_6
        push    r14
        push    rbx
        push    rax
        mov     rbx, rdi
        xor     r14d, r14d
        jmp     .LBB1_2
.LBB1_4:
        inc     r14
        mov     rdi, rbx
        call    strlen@PLT
        cmp     r14, rax
        jae     .LBB1_5
.LBB1_2:
        cmp     byte ptr [rbx + r14], 32
        jne     .LBB1_4
        mov     byte ptr [rbx + r14], 95
        jmp     .LBB1_4
.LBB1_5:
        add     rsp, 8
        pop     rbx
        pop     r14
.LBB1_6:
        ret
