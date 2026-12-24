# GCC 16.2.0, x86-64
# gcc -std=c17 -O2 -S -masm=intel c/attributes.c
checked_total_cold:
        test    esi, esi
        jle     .L26
        mov     r8, rdi
        mov     esi, esi
        xor     eax, eax
        xor     ecx, ecx
.L30:
        mov     edx, DWORD PTR [r8+rax*4]
        test    edx, edx
        js      .L34
        add     rax, 1
        add     ecx, edx
        cmp     rsi, rax
        jne     .L30
        mov     eax, ecx
        ret
.L26:
        xor     ecx, ecx
        mov     eax, ecx
        ret
checked_total_cold.cold:
.L34:
        sub     rsp, 40
.L28:
        mov     edi, eax
        mov     QWORD PTR [rsp+24], r8
        mov     DWORD PTR [rsp+20], ecx
        mov     QWORD PTR [rsp+8], rsi
        mov     QWORD PTR [rsp], rax
        call    report_cold
        mov     rax, QWORD PTR [rsp]
        mov     r8, QWORD PTR [rsp+24]
        mov     rsi, QWORD PTR [rsp+8]
        mov     ecx, DWORD PTR [rsp+20]
        mov     edx, DWORD PTR [r8+rax*4]
.L24:
        add     rax, 1
        add     ecx, edx
        cmp     rsi, rax
        je      .L35
        mov     edx, DWORD PTR [r8+rax*4]
        test    edx, edx
        jns     .L24
        jmp     .L28
.L35:
        mov     eax, ecx
        add     rsp, 40
        ret
