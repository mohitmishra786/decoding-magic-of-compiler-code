# rustc 1.100.1, x86-64-v3
# rustc --crate-type=lib --emit=asm -O -C target-cpu=x86-64-v3 \
#   -C llvm-args=-x86-asm-syntax=intel rust/sum.rs
sum_lanes_rs:
        lea     rax, [4*rsi]
        movabs  rcx, 9223372036854775776
        and     rcx, rax
        je      .LBB2_1
        lea     r8, [rcx - 32]
        mov     r9d, r8d
        shr     r9d, 5
        inc     r9d
        vxorps  xmm0, xmm0, xmm0
        mov     rdx, rdi
        and     r9d, 7
        je      .LBB2_4
.LBB2_3:
        vaddps  ymm0, ymm0, ymmword ptr [rdx]
        add     rdx, 32
        dec     r9
        jne     .LBB2_3
.LBB2_4:
        cmp     r8, 224
        jb      .LBB2_7
        add     rcx, rdi
.LBB2_6:
        vaddps  ymm0, ymm0, ymmword ptr [rdx]
        vaddps  ymm0, ymm0, ymmword ptr [rdx + 32]
        vaddps  ymm0, ymm0, ymmword ptr [rdx + 64]
        vaddps  ymm0, ymm0, ymmword ptr [rdx + 96]
        vaddps  ymm0, ymm0, ymmword ptr [rdx + 128]
        vaddps  ymm0, ymm0, ymmword ptr [rdx + 160]
        vaddps  ymm0, ymm0, ymmword ptr [rdx + 192]
        vaddps  ymm0, ymm0, ymmword ptr [rdx + 224]
        add     rdx, 256
        cmp     rdx, rcx
        jne     .LBB2_6
.LBB2_7:
        vextractf128 xmm1, ymm0, 1
        vmovshdup xmm2, xmm0
        vaddss  xmm2, xmm0, xmm2
        vshufpd xmm3, xmm0, xmm0, 1
        vaddss  xmm2, xmm2, xmm3
        vshufps xmm0, xmm0, xmm0, 255
        vaddss  xmm0, xmm2, xmm0
        vaddss  xmm0, xmm0, xmm1
        vmovshdup xmm2, xmm1
        vaddss  xmm0, xmm0, xmm2
        vshufpd xmm2, xmm1, xmm1, 1
        vaddss  xmm0, xmm0, xmm2
        vshufps xmm1, xmm1, xmm1, 255
        vaddss  xmm0, xmm0, xmm1
        and     rax, 28
        jne     .LBB2_9
.LBB2_12:
        vzeroupper
        ret
.LBB2_1:
        vxorps  xmm0, xmm0, xmm0
        and     rax, 28
        je      .LBB2_12
.LBB2_9:
        movabs  rcx, 2305843009213693944
        and     rsi, rcx
        lea     rcx, [rdi + 4*rsi]
        shr     eax, 2
        vmovss  xmm1, dword ptr [rip + .LCPI2_0]
        xor     edx, edx
.LBB2_10:
        vaddss  xmm1, xmm1, dword ptr [rcx + 4*rdx]
        inc     rdx
        cmp     rax, rdx
        jne     .LBB2_10
        vaddss  xmm0, xmm0, xmm1
        vzeroupper
        ret
.LCPI2_0:
        .long   0x80000000
