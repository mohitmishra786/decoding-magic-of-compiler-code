# rustc 1.100.1, x86-64
# rustc --crate-type=lib --emit=asm -O \
#   -C llvm-args=-x86-asm-syntax=intel rust/search.rs
search_rs:
        mov     rax, rsi
        test    rsi, rsi
        je      .LBB1_4
        xor     ecx, ecx
        cmp     rax, 1
        je      .LBB1_3
.LBB1_2:
        mov     rsi, rax
        shr     rsi
        lea     r8, [rsi + rcx]
        cmp     dword ptr [rdi + 4*r8], edx
        cmovl   rcx, r8
        sub     rax, rsi
        cmp     rax, 1
        ja      .LBB1_2
.LBB1_3:
        xor     eax, eax
        cmp     dword ptr [rdi + 4*rcx], edx
        setl    al
        add     rax, rcx
.LBB1_4:
        ret
