# rustc 1.100.1, x86-64
# rustc --crate-type=lib --emit=asm -O \
#   -C llvm-args=-x86-asm-syntax=intel rust/div.rs
div13_rs:
        movsxd  rax, edi
        imul    rax, rax, 1321528399
        mov     rcx, rax
        shr     rcx, 63
        sar     rax, 34
        add     eax, ecx
        ret
