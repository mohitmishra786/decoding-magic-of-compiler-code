# rustc 1.100.1, x86-64
# rustc --crate-type=lib --emit=asm -O \
#   -C llvm-args=-x86-asm-syntax=intel rust/idioms.rs
clear_rs:
        test    rsi, rsi
        je      .LBB0_1
        mov     rdx, rsi
        shl     rdx, 2
        xor     esi, esi
        jmp     qword ptr [rip + memset@GOTPCREL]
.LBB0_1:
        ret
