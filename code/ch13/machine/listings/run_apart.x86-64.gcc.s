# GCC 16.2.0, x86-64
# gcc -std=c17 -O2 -S -masm=intel c/machine.c
run:
        push    rbp
        pxor    xmm0, xmm0
        mov     rbp, rdi
        push    rbx
        xor     ebx, ebx
        sub     rsp, 72
        mov     QWORD PTR [rsp+56], 0
        mov     QWORD PTR [rsp], rsi
        movups  XMMWORD PTR [rsp+8], xmm0
        movups  XMMWORD PTR [rsp+24], xmm0
        movups  XMMWORD PTR [rsp+40], xmm0
.L16:
        movsxd  rax, ebx
        lea     rax, [rbp+0+rax*8]
        movzx   edx, BYTE PTR [rax+1]
        movzx   ecx, BYTE PTR [rax+2]
        movzx   esi, BYTE PTR [rax+3]
        movsxd  rdi, DWORD PTR [rax+4]
        cmp     BYTE PTR [rax], 8
        ja      .L17
        movzx   eax, BYTE PTR [rax]
        jmp     [QWORD PTR .L4[0+rax*8]]
.L4:
        .quad   .L12
        .quad   .L11
        .quad   .L10
        .quad   .L9
        .quad   .L8
        .quad   .L7
        .quad   .L6
        .quad   .L5
        .quad   .L3
.L5:
        mov     ebx, edi
        jmp     .L16
.L6:
        cmp     QWORD PTR [rsp+rdx*8], 0
        jne     .L5
.L13:
        add     ebx, 1
        jmp     .L16
.L7:
        mov     rax, QWORD PTR [rsp+rsi*8]
        cmp     QWORD PTR [rsp+rcx*8], rax
        setl    al
        movzx   eax, al
        mov     QWORD PTR [rsp+rdx*8], rax
        jmp     .L13
.L8:
        mov     rax, QWORD PTR [rsp+rcx*8]
        sar     rax
        mov     QWORD PTR [rsp+rdx*8], rax
        jmp     .L13
.L9:
        mov     rax, QWORD PTR [rsp+rcx*8]
        and     eax, 1
        mov     QWORD PTR [rsp+rdx*8], rax
        jmp     .L13
.L10:
        mov     rdi, QWORD PTR [rsp+rcx*8]
        lea     rsi, [rsp+rdx*8]
        call    checked_triple
        test    al, al
        jne     .L13
.L14:
        mov     rax, -1
        jmp     .L1
.L11:
        mov     rsi, QWORD PTR [rsp+rsi*8]
        mov     rdi, QWORD PTR [rsp+rcx*8]
        lea     rdx, [rsp+rdx*8]
        call    checked_add
        test    al, al
        jne     .L13
        jmp     .L14
.L12:
        mov     QWORD PTR [rsp+rdx*8], rdi
        jmp     .L13
.L3:
        mov     rax, QWORD PTR [rsp+rdx*8]
.L1:
        add     rsp, 72
        pop     rbx
        pop     rbp
        ret
run.cold:
.L17:
        mov     rax, -2
        jmp     .L1
