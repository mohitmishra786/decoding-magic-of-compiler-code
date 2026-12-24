# Clang 23.1.8, x86-64-v3
# clang -std=c17 -O3 -march=x86-64-v3 -S -masm=intel c/add.c
add_1024:
        xor     eax, eax
.LBB2_1:
        vmovups ymm0, ymmword ptr [rsi + 4*rax]
        vmovups ymm1, ymmword ptr [rsi + 4*rax + 32]
        vmovups ymm2, ymmword ptr [rsi + 4*rax + 64]
        vmovups ymm3, ymmword ptr [rsi + 4*rax + 96]
        vaddps  ymm0, ymm0, ymmword ptr [rdx + 4*rax]
        vaddps  ymm1, ymm1, ymmword ptr [rdx + 4*rax + 32]
        vaddps  ymm2, ymm2, ymmword ptr [rdx + 4*rax + 64]
        vaddps  ymm3, ymm3, ymmword ptr [rdx + 4*rax + 96]
        vmovups ymmword ptr [rdi + 4*rax], ymm0
        vmovups ymmword ptr [rdi + 4*rax + 32], ymm1
        vmovups ymmword ptr [rdi + 4*rax + 64], ymm2
        vmovups ymmword ptr [rdi + 4*rax + 96], ymm3
        vmovups ymm0, ymmword ptr [rsi + 4*rax + 128]
        vmovups ymm1, ymmword ptr [rsi + 4*rax + 160]
        vmovups ymm2, ymmword ptr [rsi + 4*rax + 192]
        vmovups ymm3, ymmword ptr [rsi + 4*rax + 224]
        vaddps  ymm0, ymm0, ymmword ptr [rdx + 4*rax + 128]
        vaddps  ymm1, ymm1, ymmword ptr [rdx + 4*rax + 160]
        vaddps  ymm2, ymm2, ymmword ptr [rdx + 4*rax + 192]
        vaddps  ymm3, ymm3, ymmword ptr [rdx + 4*rax + 224]
        vmovups ymmword ptr [rdi + 4*rax + 128], ymm0
        vmovups ymmword ptr [rdi + 4*rax + 160], ymm1
        vmovups ymmword ptr [rdi + 4*rax + 192], ymm2
        vmovups ymmword ptr [rdi + 4*rax + 224], ymm3
        add     rax, 64
        cmp     rax, 1024
        jne     .LBB2_1
        vzeroupper
        ret
