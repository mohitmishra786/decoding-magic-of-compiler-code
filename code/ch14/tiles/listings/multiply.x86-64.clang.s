# Clang 23.1.8, x86-64
# clang -std=c17 -O3 -S -masm=intel c/multiply.c
multiply:
        mov     rax, qword ptr [rip + a@GOTPCREL]
        add     rax, 24
        xor     ecx, ecx
        mov     edx, 12288
        add     rdx, qword ptr [rip + b@GOTPCREL]
        mov     rsi, qword ptr [rip + c@GOTPCREL]
.LBB0_1:
        mov     rdi, rcx
        shl     rdi, 12
        add     rdi, rsi
        mov     r8, rdx
        xor     r9d, r9d
.LBB0_2:
        movsd   xmm0, qword ptr [rdi + 8*r9]
        mov     r10, r8
        xor     r11d, r11d
.LBB0_3:
        movsd   xmm1, qword ptr [rax + 8*r11 - 24]
        mulsd   xmm1, qword ptr [r10 - 12288]
        movsd   xmm2, qword ptr [rax + 8*r11 - 16]
        addsd   xmm1, xmm0
        mulsd   xmm2, qword ptr [r10 - 8192]
        addsd   xmm2, xmm1
        movsd   xmm1, qword ptr [rax + 8*r11 - 8]
        mulsd   xmm1, qword ptr [r10 - 4096]
        addsd   xmm1, xmm2
        movsd   xmm0, qword ptr [rax + 8*r11]
        mulsd   xmm0, qword ptr [r10]
        addsd   xmm0, xmm1
        add     r11, 4
        add     r10, 16384
        cmp     r11, 512
        jne     .LBB0_3
        movsd   qword ptr [rdi + 8*r9], xmm0
        inc     r9
        add     r8, 8
        cmp     r9, 512
        jne     .LBB0_2
        inc     rcx
        add     rax, 4096
        cmp     rcx, 512
        jne     .LBB0_1
        ret
