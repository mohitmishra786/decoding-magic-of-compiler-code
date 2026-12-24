# GCC 16.2.0, x86-64
# gcc -std=c17 -O2 -S -masm=intel c/length.c
replace_spaces:
        push    rbp
        mov     rbp, rdi
        push    rbx
        xor     ebx, ebx
        sub     rsp, 8
        jmp     .L15
.L17:
        cmp     BYTE PTR [rbp+0+rbx], 32
        jne     .L16
        mov     BYTE PTR [rbp+0+rbx], 95
.L16:
        add     rbx, 1
.L15:
        mov     rdi, rbp
        call    strlen
        cmp     rbx, rax
        jb      .L17
        add     rsp, 8
        pop     rbx
        pop     rbp
        ret
