# rustc 1.100.1, x86-64
# rustc --crate-type=lib --emit=asm -O \
#   -C llvm-args=-x86-asm-syntax=intel rust/shape.rs
area_of_rect:
        mov     eax, dword ptr [rdi + 4]
        imul    eax, dword ptr [rdi]
        ret
