# Clang 23.1.8, x86-64
# clang -std=c17 -O2 -S -masm=intel c/recursion.c
fibonacci:
        push    rbp
        push    rbx
        push    rax
        mov     ebx, edi
        xor     ebp, ebp
        cmp     edi, 2
        jb      .LBB2_3
        xor     ebp, ebp
.LBB2_2:
        lea     edi, [rbx - 1]
        call    fibonacci
        add     ebx, -2
        add     ebp, eax
        cmp     ebx, 1
        ja      .LBB2_2
.LBB2_3:
        add     ebp, ebx
        mov     eax, ebp
        add     rsp, 8
        pop     rbx
        pop     rbp
        ret
