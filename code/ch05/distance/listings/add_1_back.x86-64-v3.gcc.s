# GCC 16.2.0, x86-64-v3
# gcc -std=c17 -O3 -march=x86-64-v3 -S -masm=intel c/distance.c
add_1_back:
        cmp     esi, 1
        jle     .L5
        lea     ecx, [rsi-2]
        mov     edx, DWORD PTR [rdi]
        lea     rax, [rdi+4]
        lea     rcx, [rdi+8+rcx*4]
.L3:
        add     edx, DWORD PTR [rax]
        add     rax, 4
        mov     DWORD PTR [rax-4], edx
        cmp     rax, rcx
        jne     .L3
.L5:
        ret
