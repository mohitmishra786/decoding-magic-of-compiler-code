# rustc 1.100.1, x86-64
# rustc --crate-type=lib --emit=asm -O \
#   -C llvm-args=-x86-asm-syntax=intel rust/add.rs
add_twice_rs:
        mov     eax, dword ptr [rdx]
        add     dword ptr [rdi], eax
        add     dword ptr [rsi], eax
        ret
