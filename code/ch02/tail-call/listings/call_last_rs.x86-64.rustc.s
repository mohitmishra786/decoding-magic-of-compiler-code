# rustc 1.100.1, x86-64
# rustc --crate-type=lib --emit=asm -O \
#   -C llvm-args=-x86-asm-syntax=intel rust/tail.rs
call_last_rs:
        inc     edi
        jmp     qword ptr [rip + step@GOTPCREL]
