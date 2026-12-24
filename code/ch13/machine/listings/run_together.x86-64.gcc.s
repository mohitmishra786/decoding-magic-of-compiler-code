# GCC 16.2.0, x86-64
# gcc -std=c17 -O2 -S -masm=intel whole/together.c
run:
        mov     QWORD PTR [rsp-16], 0
        pxor    xmm0, xmm0
        xor     edx, edx
        mov     QWORD PTR [rsp-72], rsi
        movups  XMMWORD PTR [rsp-64], xmm0
        movups  XMMWORD PTR [rsp-48], xmm0
        movups  XMMWORD PTR [rsp-32], xmm0
.L32:
        lea     r8d, [rdx+1]
        movsxd  rdx, edx
        lea     rax, [rdi+rdx*8]
        movzx   ecx, BYTE PTR [rax+1]
        movzx   esi, BYTE PTR [rax+2]
        movzx   r9d, BYTE PTR [rax+3]
        movsxd  rdx, DWORD PTR [rax+4]
        cmp     BYTE PTR [rax], 8
        ja      .L33
        movzx   eax, BYTE PTR [rax]
        jmp     [QWORD PTR .L15[0+rax*8]]
.L15:
        .quad   .L23
        .quad   .L22
        .quad   .L21
        .quad   .L20
        .quad   .L19
        .quad   .L18
        .quad   .L17
        .quad   .L32
        .quad   .L14
.L17:
        cmp     QWORD PTR [rsp-72+rcx*8], 0
        cmove   edx, r8d
        jmp     .L32
.L18:
        mov     rax, QWORD PTR [rsp-72+r9*8]
        cmp     QWORD PTR [rsp-72+rsi*8], rax
        setl    al
        movzx   eax, al
        mov     QWORD PTR [rsp-72+rcx*8], rax
.L24:
        mov     edx, r8d
        jmp     .L32
.L19:
        mov     rax, QWORD PTR [rsp-72+rsi*8]
        sar     rax
        mov     QWORD PTR [rsp-72+rcx*8], rax
        jmp     .L24
.L20:
        mov     rax, QWORD PTR [rsp-72+rsi*8]
        and     eax, 1
        mov     QWORD PTR [rsp-72+rcx*8], rax
        jmp     .L24
.L21:
        imul    rax, QWORD PTR [rsp-72+rsi*8], 3
        jo      .L27
        add     rax, 1
        mov     QWORD PTR [rsp-72+rcx*8], rax
        jno     .L24
.L27:
        mov     rax, -1
        ret
.L22:
        mov     rax, QWORD PTR [rsp-72+rsi*8]
        add     rax, QWORD PTR [rsp-72+r9*8]
        mov     QWORD PTR [rsp-72+rcx*8], rax
        jno     .L24
        jmp     .L27
.L14:
        mov     rax, QWORD PTR [rsp-72+rcx*8]
        ret
.L23:
        mov     QWORD PTR [rsp-72+rcx*8], rdx
        jmp     .L24
run.cold:
.L33:
        mov     rax, -2
        ret
