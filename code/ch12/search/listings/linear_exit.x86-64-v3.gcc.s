# GCC 16.2.0, x86-64-v3
# gcc -std=c17 -O3 -march=x86-64-v3 -S -masm=intel c/search.c
linear_exit:
        mov     ecx, edx
        test    esi, esi
        jle     .L8
        mov     rax, rdi
        mov     r9d, 11
        lea     r10d, [rsi-1]
        shr     rax, 2
        neg     rax
        mov     edx, eax
        and     edx, 7
        lea     r8d, [rdx+8]
        cmp     r8d, r9d
        cmovb   r8d, r9d
        cmp     r10d, r8d
        jb      .L9
        test    edx, edx
        je      .L10
        cmp     ecx, DWORD PTR [rdi]
        jle     .L11
        test    al, 6
        je      .L12
        cmp     ecx, DWORD PTR [rdi+4]
        jle     .L13
        cmp     edx, 2
        jbe     .L14
        cmp     ecx, DWORD PTR [rdi+8]
        jle     .L15
        test    al, 4
        je      .L16
        cmp     ecx, DWORD PTR [rdi+12]
        jle     .L17
        cmp     edx, 4
        je      .L18
        cmp     ecx, DWORD PTR [rdi+16]
        jle     .L19
        cmp     edx, 5
        je      .L20
        cmp     ecx, DWORD PTR [rdi+20]
        jle     .L21
        cmp     edx, 7
        jne     .L22
        cmp     ecx, DWORD PTR [rdi+24]
        jle     .L23
        mov     r10d, 7
.L5:
        mov     r9d, esi
        vmovd   xmm1, ecx
        lea     rax, [rdi+rdx*4]
        sub     r9d, edx
        vpbroadcastd ymm1, xmm1
        xor     edx, edx
        mov     r8d, r9d
        and     r8d, -8
        jmp     .L7
.L6:
        add     edx, 8
        add     rax, 32
        cmp     r8d, edx
        je      .L41
.L7:
        vpminsd ymm0, ymm1, YMMWORD PTR [rax]
        vpcmpeqd ymm0, ymm1, ymm0
        vptest  ymm0, ymm0
        je      .L6
        lea     eax, [rdx+r10]
        vzeroupper
.L4:
        mov     r8d, eax
        cmp     DWORD PTR [rdi+r8*4], ecx
        jge     .L1
        lea     edx, [rax+1]
        cmp     edx, esi
        jge     .L8
        cmp     ecx, DWORD PTR [rdi+4+r8*4]
        jle     .L37
        lea     edx, [rax+2]
        cmp     esi, edx
        jle     .L8
        cmp     ecx, DWORD PTR [rdi+8+r8*4]
        jle     .L37
        lea     edx, [rax+3]
        cmp     esi, edx
        jle     .L8
        cmp     ecx, DWORD PTR [rdi+12+r8*4]
        jle     .L37
        lea     edx, [rax+4]
        cmp     esi, edx
        jle     .L8
        cmp     ecx, DWORD PTR [rdi+16+r8*4]
        jle     .L37
        lea     edx, [rax+5]
        cmp     esi, edx
        jle     .L8
        cmp     ecx, DWORD PTR [rdi+20+r8*4]
        jle     .L37
        lea     edx, [rax+6]
        cmp     esi, edx
        jle     .L8
        cmp     ecx, DWORD PTR [rdi+24+r8*4]
        jle     .L37
        lea     edx, [rax+7]
        cmp     esi, edx
        jle     .L8
        cmp     ecx, DWORD PTR [rdi+28+r8*4]
        jle     .L37
        lea     edx, [rax+8]
        cmp     esi, edx
        jle     .L8
        cmp     ecx, DWORD PTR [rdi+32+r8*4]
        jle     .L37
        lea     edx, [rax+9]
        cmp     esi, edx
        jle     .L8
        cmp     ecx, DWORD PTR [rdi+36+r8*4]
        jle     .L37
        lea     edx, [rax+10]
        cmp     esi, edx
        jle     .L8
        cmp     ecx, DWORD PTR [rdi+40+r8*4]
        jle     .L37
        lea     edx, [rax+11]
        cmp     esi, edx
        jle     .L8
        cmp     ecx, DWORD PTR [rdi+44+r8*4]
        jle     .L37
        lea     edx, [rax+12]
        cmp     esi, edx
        jle     .L8
        cmp     ecx, DWORD PTR [rdi+48+r8*4]
        jle     .L37
        lea     edx, [rax+13]
        cmp     esi, edx
        jle     .L8
        cmp     ecx, DWORD PTR [rdi+52+r8*4]
        jle     .L37
        lea     edx, [rax+14]
        cmp     esi, edx
        jle     .L8
        cmp     ecx, DWORD PTR [rdi+56+r8*4]
        jle     .L37
        add     eax, 15
        cmp     esi, eax
        jle     .L8
        cmp     ecx, DWORD PTR [rdi+60+r8*4]
        cmovg   eax, esi
        ret
.L39:
        vzeroupper
.L8:
        mov     eax, esi
        ret
.L37:
        mov     eax, edx
.L1:
        ret
.L41:
        cmp     r9d, r8d
        je      .L39
        lea     eax, [r8+r10]
        vzeroupper
        jmp     .L4
.L10:
        xor     r10d, r10d
        jmp     .L5
.L9:
        xor     eax, eax
        jmp     .L4
.L18:
        mov     r10d, 4
        jmp     .L5
.L11:
        xor     eax, eax
        ret
.L12:
        mov     r10d, 1
        jmp     .L5
.L13:
        mov     eax, 1
        ret
.L14:
        mov     r10d, 2
        jmp     .L5
.L15:
        mov     eax, 2
        ret
.L16:
        mov     r10d, 3
        jmp     .L5
.L17:
        mov     eax, 3
        ret
.L19:
        mov     eax, 4
        ret
.L20:
        mov     r10d, 5
        jmp     .L5
.L21:
        mov     eax, 5
        ret
.L22:
        mov     r10d, 6
        jmp     .L5
.L23:
        mov     eax, 6
        ret
