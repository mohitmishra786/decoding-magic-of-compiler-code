# GCC 16.2.0, x86-64
# gcc -std=c17 -O2 -S -masm=intel c/total.c
total_digits:
        mov     r8, rsi
        xor     esi, esi
.L26:
        cmp     rdi, r8
        jnb     .L12
.L14:
        add     rdi, 1
        cmp     BYTE PTR [rdi-1], 44
        jne     .L14
.L15:
        add     rdi, 1
        cmp     BYTE PTR [rdi-1], 44
        jne     .L15
        movzx   eax, BYTE PTR [rdi]
        lea     edx, [rax-48]
        cmp     dl, 9
        ja      .L18
        xor     edx, edx
.L17:
        sub     eax, 48
        lea     rdx, [rdx+rdx*4]
        add     rdi, 1
        movsx   rax, al
        lea     rdx, [rax+rdx*2]
        movzx   eax, BYTE PTR [rdi]
        lea     ecx, [rax-48]
        cmp     cl, 9
        jbe     .L17
        add     rsi, rdx
.L18:
        add     rdi, 1
        cmp     BYTE PTR [rdi-1], 10
        je      .L26
        add     rdi, 1
        cmp     BYTE PTR [rdi-1], 10
        jne     .L18
        jmp     .L26
.L12:
        mov     rax, rsi
        ret
