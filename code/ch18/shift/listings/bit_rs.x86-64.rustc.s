# rustc 1.100.1, x86-64
# rustc --crate-type=lib --emit=asm -O \
#   -C llvm-args=-x86-asm-syntax=intel rust/shift.rs
bit_rs:
        mov     ecx, edi
        mov     edx, 1
        shl     edx, cl
        xor     eax, eax
        cmp     edi, 32
        cmovb   eax, edx
        ret
