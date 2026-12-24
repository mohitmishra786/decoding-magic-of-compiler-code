# rustc 1.100.1, x86-64
# rustc --crate-type=lib --emit=asm -O \
#   -C llvm-args=-x86-asm-syntax=intel rust/days.rs
days_rs:
        add     edi, -2
        mov     eax, 31
        cmp     edi, 9
        ja      .LBB0_2
        mov     eax, edi
        lea     rcx, [rip + .Lswitch.table.days_rs]
        movzx   eax, byte ptr [rax + rcx]
.LBB0_2:
        ret
