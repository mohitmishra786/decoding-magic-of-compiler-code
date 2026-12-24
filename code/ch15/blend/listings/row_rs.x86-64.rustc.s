# rustc 1.100.1, x86-64
# rustc --crate-type=lib --emit=asm -O \
#   -C llvm-args=-x86-asm-syntax=intel rust/blend.rs
row_rs:
        cmp     rsi, rcx
        cmovb   rcx, rsi
        cmp     rcx, r9
        cmovae  rcx, r9
        test    rcx, rcx
        je      .LBB0_7
        cmp     rcx, 4
        jae     .LBB0_4
        xor     eax, eax
        jmp     .LBB0_3
.LBB0_4:
        movabs  rax, 2305843009213693948
        and     rax, rcx
        lea     rsi, [4*rcx]
        and     rsi, -16
        xor     r9d, r9d
        movdqa  xmm0, xmmword ptr [rip + .LCPI0_0]
.LBB0_5:
        movdqu  xmm1, xmmword ptr [rdx + r9]
        movdqu  xmm2, xmmword ptr [r8 + r9]
        movdqa  xmm3, xmm1
        paddd   xmm3, xmm3
        paddd   xmm3, xmm1
        movdqa  xmm1, xmm2
        pslld   xmm1, 2
        paddd   xmm1, xmm2
        paddd   xmm1, xmm3
        paddd   xmm1, xmm0
        psrad   xmm1, 3
        movdqu  xmmword ptr [rdi + r9], xmm1
        add     r9, 16
        cmp     rsi, r9
        jne     .LBB0_5
        jmp     .LBB0_6
.LBB0_3:
        mov     esi, dword ptr [rdx + 4*rax]
        mov     r9d, dword ptr [r8 + 4*rax]
        lea     esi, [rsi + 2*rsi]
        lea     r9d, [r9 + 4*r9]
        add     esi, r9d
        add     esi, 4
        sar     esi, 3
        mov     dword ptr [rdi + 4*rax], esi
        inc     rax
.LBB0_6:
        cmp     rcx, rax
        jne     .LBB0_3
.LBB0_7:
        ret
.LCPI0_0:
        .long   4
        .long   4
        .long   4
        .long   4
