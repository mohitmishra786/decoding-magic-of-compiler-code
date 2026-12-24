# Clang 23.1.8, x86-64
# clang -std=c17 -O2 -S -masm=intel c/blend.c
row_apart:
        test    rcx, rcx
        je      .LBB2_4
        push    r15
        push    r14
        push    r13
        push    r12
        push    rbx
        mov     rbx, rcx
        mov     r14, rdx
        mov     r15, rsi
        mov     r12, rdi
        xor     r13d, r13d
.LBB2_2:
        mov     edi, dword ptr [r15 + 4*r13]
        mov     esi, dword ptr [r14 + 4*r13]
        call    blend_apart
        mov     dword ptr [r12 + 4*r13], eax
        inc     r13
        cmp     rbx, r13
        jne     .LBB2_2
        pop     rbx
        pop     r12
        pop     r13
        pop     r14
        pop     r15
.LBB2_4:
        ret
