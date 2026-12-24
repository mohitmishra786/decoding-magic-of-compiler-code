# rustc 1.100.1, x86-64
# rustc --crate-type=lib --emit=asm -O \
#   -C llvm-args=-x86-asm-syntax=intel rust/sum.rs
sum_to_rs:
        xor     eax, eax
        test    edi, edi
        jle     .LBB0_4
        cmp     edi, 1
        je      .LBB0_3
        lea     eax, [rdi - 2]
        lea     ecx, [rdi - 3]
        imul    rcx, rax
        shr     rcx
        lea     eax, [rcx + 2*rdi]
        add     eax, -3
.LBB0_3:
        add     eax, edi
.LBB0_4:
        ret
